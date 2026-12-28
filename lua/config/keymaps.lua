-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
local map = LazyVim.safe_keymap_set

map("n", "<A-Left>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev Buffer" })
map("n", "<A-Right>", "<cmd>BufferLineCycleNext<cr>", { desc = "Next Buffer" })
map("n", "<A-S-Left>", "<cmd>BufferLineMovePrev<cr>", { desc = "Move buffer left" })
map("n", "<A-S-Right>", "<cmd>BufferLineMoveNext<cr>", { desc = "Move buffer right" })
