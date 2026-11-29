return {
  {
    "G00380316/live-server.nvim",
    cmd = "LiveServer",
    keys = {
      { "<leader>ls", "<Cmd>LiveServer toggle<CR>", desc = "Toggle Live Server" },
      { "<leader>lm", "<Cmd>LiveServer<CR>", desc = "Live Server Manager" },
      { "<leader>lo", "<Cmd>LiveServer open<CR>", desc = "Open in Browser" },
      { "<leader>ll", "<Cmd>LiveServer logs<CR>", desc = "Live Server Logs" },
    },
    opts = {},
  },
}
