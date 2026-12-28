-- Automatic Tailwind CSS class sorting on save.
--
-- Uses the tailwindcss-language-server request that powers VS Code's
-- "Tailwind CSS: Sort Selection" command (the same request used by
-- tailwind-autosort.nvim / tailwind-tools.nvim). Class lists are located with
-- Treesitter in HTML and Angular templates, including Angular inline templates
-- (the injected `angular` parser from queries/angular/tailwind.scm), plus
-- CSS `@apply` statements.

local M = {}

local supported = {
  astro = true,
  css = true,
  html = true,
  htmlangular = true,
  javascript = true,
  javascriptreact = true,
  less = true,
  postcss = true,
  sass = true,
  scss = true,
  svelte = true,
  typescript = true,
  typescriptreact = true,
  vue = true,
}

local css_apply_filetypes = {
  css = true,
  less = true,
  postcss = true,
  sass = true,
  scss = true,
}

local query_name = "tailwind"

--- Collect Treesitter ranges for HTML/Angular `class` attributes.
---@param bufnr integer
---@param ranges table[]
local function add_template_ranges(bufnr, ranges)
  local ok, parser = pcall(vim.treesitter.get_parser, bufnr)
  if not ok or not parser then
    return
  end

  parser:parse(true)
  parser:for_each_tree(function(tree, lang_tree)
    local lang = lang_tree:lang()
    local query = vim.treesitter.query.get(lang, query_name)
    if not query then
      return
    end

    for id, node in query:iter_captures(tree:root(), bufnr, 0, -1) do
      if query.captures[id] == "tailwind" then
        local srow, scol, erow, ecol = node:range()
        ranges[#ranges + 1] = { srow, scol, erow, ecol }
      end
    end
  end)
end

--- Collect single-line CSS `@apply` class lists.
---@param bufnr integer
---@param ranges table[]
local function add_apply_ranges(bufnr, ranges)
  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
  for row, line in ipairs(lines) do
    local init = 1
    while true do
      local s, e, capture = line:find("@apply%s+([^;]+)", init)
      if not s then
        break
      end
      local text = vim.trim(capture)
      if text ~= "" then
        local scol = e - #capture + 1
        -- Trim trailing spaces from the captured range.
        local trailing = #capture - #capture:gsub("%s+$", "")
        ranges[#ranges + 1] = { row - 1, scol - 1, row - 1, e - trailing }
      end
      init = e + 1
    end
  end
end

--- Class lists that contain template syntax must not be reordered token-wise.
---@param text string
---@return boolean
local function is_sortable(text)
  if text == "" or text:find("\n", 1, true) then
    return false
  end
  for _, marker in ipairs({ "{{", "}}", "{%", "%}", "<%", "%>", "${" }) do
    if text:find(marker, 1, true) then
      return false
    end
  end
  return true
end

--- Sort all Tailwind class lists in a buffer.
---@param bufnr? integer
---@param opts? { silent?: boolean }
---@return integer changed, string? err
function M.sort(bufnr, opts)
  opts = opts or {}
  bufnr = bufnr == 0 and vim.api.nvim_get_current_buf() or (bufnr or vim.api.nvim_get_current_buf())
  local ft = vim.bo[bufnr].filetype
  if not supported[ft] then
    return 0, nil
  end

  local clients = vim.lsp.get_clients({ name = "tailwindcss", bufnr = bufnr })
  local client = clients[1]
  if not client then
    return 0, opts.silent and nil or "tailwindcss language server is not attached to this buffer"
  end
  if not client.request_sync then
    return 0, "this Neovim version does not support synchronous LSP requests"
  end

  local raw_ranges = {}
  add_template_ranges(bufnr, raw_ranges)
  if css_apply_filetypes[ft] then
    add_apply_ranges(bufnr, raw_ranges)
  end

  local ranges, class_lists = {}, {}
  for _, range in ipairs(raw_ranges) do
    local srow, scol, erow, ecol = unpack(range)
    local text = table.concat(vim.api.nvim_buf_get_text(bufnr, srow, scol, erow, ecol, {}), "\n")
    if is_sortable(text) and vim.trim(text) ~= "" then
      ranges[#ranges + 1] = range
      class_lists[#class_lists + 1] = text
    end
  end
  if #ranges == 0 then
    return 0, nil
  end

  local params = vim.lsp.util.make_text_document_params(bufnr)
  params.classLists = class_lists

  local tick = vim.api.nvim_buf_get_changedtick(bufnr)
  local response = client:request_sync("@/tailwindCSS/sortSelection", params, 2000, bufnr)
  if not response then
    return 0, opts.silent and nil or "Tailwind LSP request timed out"
  end
  if response.err then
    return 0, opts.silent and nil or ("Tailwind LSP error: " .. vim.inspect(response.err))
  end
  local result = response.result
  if not result or result.error then
    local reason = result and result.error or "empty response"
    if reason == "no-project" then
      return 0, opts.silent and nil or "no Tailwind CSS project found for this buffer"
    end
    return 0, opts.silent and nil or ("Tailwind sort failed: " .. tostring(reason))
  end
  if not vim.api.nvim_buf_is_valid(bufnr) or vim.api.nvim_buf_get_changedtick(bufnr) ~= tick then
    return 0, nil
  end

  -- Apply from the bottom of the buffer upwards so earlier edits do not shift
  -- the ranges of later ones.
  local order = {}
  for i = 1, #ranges do
    order[i] = i
  end
  table.sort(order, function(a, b)
    local ra, rb = ranges[a], ranges[b]
    if ra[1] == rb[1] then
      return ra[2] > rb[2]
    end
    return ra[1] > rb[1]
  end)

  local changed = 0
  for _, idx in ipairs(order) do
    local sorted = result.classLists and result.classLists[idx]
    if type(sorted) == "string" and sorted ~= class_lists[idx] and sorted ~= "" then
      local srow, scol, erow, ecol = unpack(ranges[idx])
      local lines = vim.split(sorted, "\n", { plain = true })
      local ok = pcall(vim.api.nvim_buf_set_text, bufnr, srow, scol, erow, ecol, lines)
      if ok then
        changed = changed + 1
      end
    end
  end
  return changed, nil
end

function M.setup()
  local group = vim.api.nvim_create_augroup("config_tailwind_sort", { clear = true })

  vim.api.nvim_create_autocmd("BufWritePre", {
    group = group,
    desc = "Sort Tailwind CSS class lists before saving",
    callback = function(ev)
      if not supported[vim.bo[ev.buf].filetype] then
        return
      end
      M.sort(ev.buf, { silent = true })
    end,
  })

  vim.api.nvim_create_user_command("TailwindSort", function()
    local changed, err = M.sort(0, { silent = true })
    if err then
      vim.notify(err, vim.log.levels.WARN, { title = "TailwindSort" })
    elseif changed > 0 then
      vim.notify(
        ("Sorted Tailwind classes in %d class list%s"):format(changed, changed == 1 and "" or "s"),
        vim.log.levels.INFO,
        { title = "TailwindSort" }
      )
    else
      vim.notify("No Tailwind class list needed sorting", vim.log.levels.INFO, { title = "TailwindSort" })
    end
  end, { desc = "Sort Tailwind CSS classes in the current buffer" })
end

return M
