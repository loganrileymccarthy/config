return {
  {
    "nickjvandyke/opencode.nvim",
    dependencies = {
      {
        "folke/snacks.nvim",
        opts = {
          input = {},
          picker = {},
          terminal = {},
        },
      },
    },
    config = function()
      vim.o.autoread = true

      -- Use "opencode" for OpenCode v2, or "opencode --port" if you are on OpenCode v1
      local opencode_cmd = "opencode"
      ---@type snacks.terminal.Opts
      local snacks_terminal_opts = {
        win = {
          position = "right",
          enter = false,
        },
      }

      ---@type opencode.Opts
      vim.g.opencode_opts = {
        server = {
          start = function()
            require("snacks.terminal").open(opencode_cmd, snacks_terminal_opts)
          end,
          stop = function()
            local term = require("snacks.terminal").get(opencode_cmd, snacks_terminal_opts)
            if term then
              term:close()
            end
          end,
          toggle = function()
            require("snacks.terminal").toggle(opencode_cmd, snacks_terminal_opts)
          end,
        },
      }

      local map = vim.keymap.set

      -- Ask OpenCode with current cursor or visual selection (@this)
      map({ "n", "x" }, "<leader>aa", function()
        require("opencode").ask("@this: ")
      end, { desc = "Ask OpenCode (@this)" })

      -- Ask OpenCode with full current buffer context
      map("n", "<leader>ab", function()
        require("opencode").ask("@buffer: ")
      end, { desc = "Ask OpenCode (@buffer)" })

      -- Open the OpenCode action/prompt picker
      map({ "n", "x" }, "<leader>ax", function()
        require("opencode").select()
      end, { desc = "Select OpenCode Action" })

      -- Toggle the embedded OpenCode terminal via snacks.terminal
      map("n", "<leader>ao", function()
        require("snacks.terminal").toggle(opencode_cmd, snacks_terminal_opts)
      end, { desc = "Toggle OpenCode Terminal" })

      -- Quick toggle from both Normal and Terminal modes
      map({ "n", "t" }, "<C-.>", function()
        require("snacks.terminal").toggle(opencode_cmd, snacks_terminal_opts)
      end, { desc = "Toggle OpenCode Terminal" })

      -- Vim operators: send a motion range or current line
      map({ "n", "x" }, "go", function()
        return require("opencode").operator("@this")
      end, { desc = "Send range to OpenCode", expr = true })

      map("n", "goo", function()
        return require("opencode").operator("@this") .. " _"
      end, { desc = "Send line to OpenCode", expr = true })
    end,
  },

  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>a", group = "ai / opencode", mode = { "n", "x" } },
      },
    },
  },
}
