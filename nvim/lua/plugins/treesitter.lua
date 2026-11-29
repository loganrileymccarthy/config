return {
  {
    "ChocolateNao/tree-sitter-gcode",
    lazy = true,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        vim.list_extend(opts.ensure_installed, { "gcode" })
      end

      -- Register parser immediately AND on TSUpdate
      local function register_gcode()
        local parsers = require("nvim-treesitter.parsers")
        parsers.gcode = {
          install_info = {
            path = vim.fn.stdpath("data") .. "/lazy/tree-sitter-gcode",
            queries = "queries", -- automatically links the repo's highlights.scm!
          },
        }
      end

      register_gcode()
      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        callback = register_gcode,
      })
    end,
  },
}
