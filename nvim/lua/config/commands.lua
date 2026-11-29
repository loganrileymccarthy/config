local agy = require("config.utils.agy")
local switch_tool = require("config.utils.switch_tool")

vim.api.nvim_create_user_command("AntigravityToggle", agy.toggle, {
  desc = "Toggle Antigravity CLI",
})

vim.api.nvim_create_user_command("SwitchTool", switch_tool.command, {
  nargs = "+", -- Accepts 1 or more space-separated arguments
  desc = "Change numerical suffixes on N, T, H, and D codes",
})

vim.api.nvim_create_user_command("AddMacro1", function()
  vim.cmd([[%s/T\([0-9]\{1,3\}\)\s\+M0\?6/G65 P8000 A1. T\1./g]])
end, { desc = "Replace tool changes with custom macro call" })

vim.api.nvim_create_user_command("RemoveKita", function()
  vim.cmd([[g/G5.1\|M999/d]])
end, { desc = "Remove Kitamura-specific G-code lines" })

vim.api.nvim_create_user_command("AddSpace", function()
  vim.cmd([[%s/\([A-Z]\)/ \1/g]]) --add space before letters
  vim.cmd([[%s/  / /g]]) --remove double spaces
  vim.cmd([[%s/^\s\+//]]) --remove leading whitespace
  vim.cmd([[%s/\([a-zA-Z]\) \([a-zA-Z]/\1\2/g]]) --remove space between 2 letters
end, { desc = "Add whitespace to g-code" })
