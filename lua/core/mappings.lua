-- Leader Key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Basic keymaps ------------------------------------

-- Save file
vim.keymap.set("n", "<leader>w", "<cmd>write<CR>", {
    desc = "Save file",
})

-- Quit
vim.keymap.set("n", "<leader>q", "<cmd>quit<CR>", {
    desc = "Quit",
})

-- Close buffer
vim.keymap.set("n", "<leader>x", "<cmd>bdelete<CR>", {
    desc = "Close buffer",
})

-- Clear search highlighting
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", {
    desc = "Clear search highlight",
})

-- Exit insert mode
vim.keymap.set("i", "jj", "<Esc>", {
    desc = "Exit insert mode",
})

-- Navigate between windows using Ctrl + hjkl
vim.keymap.set("n", "<C-h>", "<C-w>h", {
    desc = "Move to left window",
})
vim.keymap.set("n", "<C-j>", "<C-w>j", {
    desc = "Move to bottom window",
})
vim.keymap.set("n", "<C-k>", "<C-w>k", {
    desc = "Move to top window",
})
vim.keymap.set("n", "<C-l>", "<C-w>l", {
    desc = "Move to right window",
})

-- Window splits
vim.keymap.set("n", "<leader>|", "<cmd>vsplit<CR>", {
    desc = "Split window vertically",
})

vim.keymap.set("n", "<leader>\\", "<cmd>split<CR>", {
    desc = "Split window horizontally",
})

-- Neo Tree Settings
vim.keymap.set("n", "<leader>e", "<cmd>Neotree float toggle reveal<CR>", {
    desc = "Toggle file explorer",
})

-- Tabs
vim.keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>")
vim.keymap.set("n", "<S-Tab>", ":BufferLineCyclePrev<CR>")
