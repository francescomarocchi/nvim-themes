-- Keep vtsls' document highlights for real symbols, but drop the bogus
-- highlight that covers an entire inline Angular template. Snacks.words shows
-- document highlights via LspReferenceText, so without this filter the whole
-- backtick block gets a background while editing the template.
local function filter_inline_template_highlights(err, result, ctx, config)
  if not err and type(result) == "table" and ctx and ctx.bufnr and vim.api.nvim_buf_is_valid(ctx.bufnr) then
    local ft = vim.bo[ctx.bufnr].filetype
    if ft == "typescript" or ft == "typescriptreact" or ft == "javascript" or ft == "javascriptreact" then
      local filtered = {}
      for _, hl in ipairs(result) do
        local s, e = hl.range.start, hl.range["end"]
        local block = e.line > s.line
        if not block then
          local line = vim.api.nvim_buf_get_lines(ctx.bufnr, s.line, s.line + 1, false)[1] or ""
          block = line:sub(s.character + 1, e.character):find("`", 1, true) ~= nil
        end
        if not block then
          filtered[#filtered + 1] = hl
        end
      end
      result = filtered
    end
  end
  return vim.lsp.handlers["textDocument/documentHighlight"](err, result, ctx, config)
end

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      -- The angular parser powers syntax highlighting inside inline
      -- @Component({ template: `...` }) templates (see
      -- queries/typescript/injections.scm, which also covers short quoted
      -- inline templates). LazyVim's nvim-treesitter spec uses
      -- opts_extend for ensure_installed, so this adds to its list.
      ensure_installed = { "angular" },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        vtsls = {
          handlers = {
            ["textDocument/documentHighlight"] = filter_inline_template_highlights,
          },
        },
      },
    },
  },
}
