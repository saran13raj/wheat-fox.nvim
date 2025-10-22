-- wheat-fox lualine theme
local M = {}

function M.get()
  local p = require("wheat-fox.palette").get()

  local paddy_wolf_lualine = {
    -- Normal mode
    normal = {
      a = { bg = p.func, fg = p.bg0, gui = "bold" },
      b = { bg = p.bg1, fg = p.fg },
      c = { bg = p.bg0, fg = p.fg_subtle },
    },
    -- Insert mode
    insert = {
      a = { bg = p.green_bright, fg = p.bg0, gui = "bold" },
      b = { bg = p.bg1, fg = p.fg },
      c = { bg = p.bg0, fg = p.fg_subtle },
    },
    -- Visual mode
    visual = {
      a = { bg = p.purple, fg = p.bg0, gui = "bold" },
      b = { bg = p.bg1, fg = p.fg },
      c = { bg = p.bg0, fg = p.fg_subtle },
    },
    -- Replace mode
    replace = {
      a = { bg = p.error, fg = p.bg0, gui = "bold" },
      b = { bg = p.bg1, fg = p.fg },
      c = { bg = p.bg0, fg = p.fg_subtle },
    },
    -- Command mode
    command = {
      a = { bg = p.cursor_line_nr, fg = p.bg0, gui = "bold" },
      b = { bg = p.bg1, fg = p.fg },
      c = { bg = p.bg0, fg = p.fg_subtle },
    },
    -- Terminal mode
    terminal = {
      a = { bg = p.cyan_escape, fg = p.bg0, gui = "bold" },
      b = { bg = p.bg1, fg = p.fg },
      c = { bg = p.bg0, fg = p.fg_subtle },
    },
    -- Inactive statusline
    inactive = {
      a = { bg = p.bg1, fg = p.fg_inactive },
      b = { bg = p.bg1, fg = p.fg_inactive },
      c = { bg = p.bg1, fg = p.fg_inactive },
    },
  }

  return paddy_wolf_lualine
end

return M

