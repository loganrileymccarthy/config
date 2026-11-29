-- toggleable antigravity terminal window

local M = {}

local state = {
  buf = nil,
  win = nil,
}

function M.toggle()
  if state.win and vim.api.nvim_win_is_valid(state.win) then
    vim.api.nvim_win_close(state.win, true)
    state.win = nil
    return
  end

  vim.cmd("botright vsplit")
  state.win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_width(state.win, math.floor(vim.o.columns * 0.35))

  if state.buf and vim.api.nvim_buf_is_valid(state.buf) then
    vim.api.nvim_win_set_buf(state.win, state.buf)
  else
    -- Use your default shell in interactive mode (-i) so ~/.zshrc or ~/.bashrc is sourced
    local shell = vim.o.shell
    local cwd = vim.fn.shellescape(vim.fn.getcwd())
    vim.cmd("terminal " .. shell .. " -ic " .. vim.fn.shellescape("cd " .. cwd .. " && agy"))
    state.buf = vim.api.nvim_get_current_buf()
    vim.bo[state.buf].buflisted = false
  end

  vim.cmd("startinsert")
end

return M
