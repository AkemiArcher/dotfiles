-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("n", "<C-PageUp>", "H", { remap = true, desc = "Prev buffer" })
vim.keymap.set("n", "<C-PageDown>", "L", { remap = true, desc = "Next buffer" })

vim.keymap.set("n", "<C-Left>", "<C-h>", { remap = true })
vim.keymap.set("n", "<C-Right>", "<C-l>", { remap = true })

vim.keymap.set("n", "<A-UP>", ":m .-2<CR>==") -- move line down(n)
vim.keymap.set("n", "<A-DOWN>", ":m .+1<CR>==") -- move line up(n)
vim.keymap.set("v", "<A-UP>", ":m '<-2<CR>gv=gv") -- move line down(v)
vim.keymap.set("v", "<A-DOWN>", ":m '>+1<CR>gv=gv") -- move line up(v)

vim.keymap.set("n", "<leader>bH", "<cmd>BufferLineMovePrev<CR>", { desc = "Move buffer left" })
vim.keymap.set("n", "<leader>bL", "<cmd>BufferLineMoveNext<CR>", { desc = "Move buffer right" })

vim.keymap.set({ "n", "x" }, "j", "h")
vim.keymap.set({ "n", "x" }, "k", "j")
vim.keymap.set({ "n", "x" }, "l", "k")
vim.keymap.set({ "n", "x" }, ";", "l")
vim.keymap.set({ "n", "x" }, "h", ";")
