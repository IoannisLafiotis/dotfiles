-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("n", "<leader>P", "<cmd>ExplorerTogglePreview<cr>")
vim.keymap.set("n", "ss", ":vsplit<Return>")
vim.keymap.set("n", "sv", ":split<Return>")
