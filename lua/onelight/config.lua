local M = {}

M.default = {
  termguicolors = true,
  terminal_colors = true,
  style = {
    transparent = false,
    inactive = false,
    float = true,
    neotree = true,
    border = true,
    title_invert = false,
    italic_comments = true,
    simple_syntax_colors = false,
  },
  palettes = {
  },
  highlights = {
  },
  plugin_default = "auto",
  plugins = {},
}

function M.user_config(opts)
  local new_config = vim.tbl_deep_extend("force", M.default, opts or {})
  return new_config
end

return M

