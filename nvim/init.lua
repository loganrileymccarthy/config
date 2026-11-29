-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
require("config.commands")

-- define gcode
vim.filetype.add({
  extension = {
    nc = "gcode",
    ncc = "gcode",
    tap = "gcode",
    cnc = "gcode",
    gcode = "gcode",
  },
})
