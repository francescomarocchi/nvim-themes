-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
local opt = vim.opt

opt.relativenumber = false

vim.g.lazyvim_lua_lsp = "emmylua_ls"

-- Make Mason-installed tools (tree-sitter CLI, formatters, linters) available
-- before LazyVim / nvim-treesitter health checks and parser builds run.
local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
if not (":" .. (vim.env.PATH or "") .. ":"):find(":" .. mason_bin .. ":", 1, true) then
  vim.env.PATH = mason_bin .. ":" .. (vim.env.PATH or "")
end
