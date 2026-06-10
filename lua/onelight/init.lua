config = require("onelight.config")

util = require("onelight.utils")

local M = { config = {} }
function M.load() 
  vim.o.background = "light"

  util.reload(M.config)

  M.colors = util.set_palettes(M.config)
  -- M.colors = colors
  local highlights = util.get_highlights(M.colors, M.config)
  util.set_highlights(highlights)

  if M.config.terminal_colors then
    util.set_terminal_colors(M.colors)
  end

end


function M.setup(opts) M.config = require("onelight.config").user_config(opts) end

function M.get_colors() return M.colors end

return M
