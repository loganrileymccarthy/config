return {
  -- Add colorscheme plugin
  { "ellisonleao/gruvbox.nvim", lazy = true, priority = 1000 },

  -- Configure LazyVim to load it
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "gruvbox",
    },
  },
}
