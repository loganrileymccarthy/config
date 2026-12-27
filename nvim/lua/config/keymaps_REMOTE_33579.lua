-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Enter normal mode with jj
vim.keymap.set("i", "jj", "<ESC>", { desc = "Exit insert mode", silent = true })
vim.keymap.set("t", "jj", "<ESC><ESC>", { desc = "Exit terminal mode", silent = true })

-- Navigate between windows easily
vim.keymap.set("n", "<C-k>", "<C-W>k", { desc = "Go to Upper Window", silent = true })
vim.keymap.set("n", "<C-j>", "<C-W>j", { desc = "Go to Lower Window", silent = true })
vim.keymap.set("n", "<C-h>", "<C-W>h", { desc = "Go to Left Window", silent = true })
vim.keymap.set("n", "<C-l>", "<C-W>l", { desc = "Go to Right Window", silent = true })

-- Switch N/T/H/D tool numbers
local switch_tool = require("config.utils.switch_tool")
vim.keymap.set("n", "<leader>zt", switch_tool.prompt, {
  desc = "Switch tool numbers",
  silent = true,
})

-- Wrap lines in parentheses
vim.keymap.set("v", "<leader>(", [[:s/^\s*\zs.\+/(&)/<CR>:nohlsearch<CR>]], {
  desc = "Wrap selected lines in parentheses",
  silent = true,
})

-- Toggle Antigravity CLI
-- local agy = require("config.utils.agy")
-- vim.keymap.set({ "n", "v", "t" }, "<leader>aa", agy.toggle, {
--   desc = "Toggle Antigravity CLI",
--   silent = true,
-- })
