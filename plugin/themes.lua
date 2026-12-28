-- :Themes [theme] — pick or switch between installed color themes.

if vim.g.loaded_theme_picker then
  return
end
vim.g.loaded_theme_picker = true

vim.api.nvim_create_user_command("Themes", function(cmd)
  local themes = require("themes")
  local argument = vim.trim(cmd.args or "")

  if argument == "" then
    vim.ui.select(themes.list(), {
      prompt = "Theme",
      format_item = function(item)
        return ("%s — %s, %s"):format(item.name, item.collection, item.kind)
      end,
    }, function(choice)
      if choice then
        vim.cmd.colorscheme(choice.slug)
      end
    end)
    return
  end

  if not themes.get(argument) then
    vim.notify(
      ("Unknown theme %q. Run :Themes to pick one."):format(argument),
      vim.log.levels.ERROR,
      { title = "Themes" }
    )
    return
  end
  vim.cmd.colorscheme(argument)
end, {
  nargs = "?",
  desc = "Load a theme, or pick one interactively",
  complete = function(lead)
    local matches = {}
    for _, item in ipairs(require("themes").list()) do
      if item.slug:find(lead, 1, true) == 1 then
        matches[#matches + 1] = item.slug
      end
    end
    return matches
  end,
})
