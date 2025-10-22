-- wheat-fox theme initialization
local M = {}

-- Default configuration
local defaults = {
  transparent = false,
  terminal_colors = true,
  styles = {
    comments = {},
    conditionals = {},
    loops = {},
    functions = {},
    keywords = {},
    strings = {},
    variables = {},
    numbers = {},
    booleans = {},
    properties = {},
    types = {},
    operators = {},
  },
  sidebars = { "qf", "help" },
  floats = { "help", "terminal", "packer" },
}

M.config = {
  options = vim.tbl_deep_extend("force", defaults, {}),
}

--- Setup function for configuration
function M.setup(options)
  M.config.options = vim.tbl_deep_extend("force", M.config.options, options or {})
end

--- Load the colorscheme
function M.colorscheme()
  -- Initialize colors
  local palette = require('wheat-fox.palette').get()
  local theme = require('wheat-fox.theme').get(palette)
  local plugin_theme = require('wheat-fox.plugins').get(palette)
  
  -- Merge theme and plugin highlights
  for group, settings in pairs(theme) do
    vim.api.nvim_set_hl(0, group, settings)
  end
  
  for group, settings in pairs(plugin_theme) do
    vim.api.nvim_set_hl(0, group, settings)
  end
  
  -- Apply terminal colors if enabled
  if M.config.options.terminal_colors then
    vim.g.terminal_color_0 = palette.bg0
    vim.g.terminal_color_1 = palette.red
    vim.g.terminal_color_2 = palette.green
    vim.g.terminal_color_3 = palette.yellow
    vim.g.terminal_color_4 = palette.blue
    vim.g.terminal_color_5 = palette.red -- using red instead of magenta to match our color scheme
    vim.g.terminal_color_6 = palette.cyan
    vim.g.terminal_color_7 = palette.fg
    vim.g.terminal_color_8 = palette.bg3
    vim.g.terminal_color_9 = palette.red
    vim.g.terminal_color_10 = palette.green
    vim.g.terminal_color_11 = palette.yellow
    vim.g.terminal_color_12 = palette.blue
    vim.g.terminal_color_13 = palette.red -- using red instead of magenta to match our color scheme
    vim.g.terminal_color_14 = palette.cyan
    vim.g.terminal_color_15 = palette.fg
  end
  
  -- Set background based on transparency option
  if not M.config.options.transparent then
    vim.api.nvim_set_hl(0, 'Normal', { bg = palette.bg0 })
    vim.api.nvim_set_hl(0, 'NormalNC', { bg = palette.bg0 })
  end
end

return M