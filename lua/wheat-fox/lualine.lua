-- wheat-fox lualine theme
local M = {}

function M.get()
  local wheat_fox = require('wheat-fox.palette').get()
  
  local wheat_fox_lualine = {
    -- Normal mode
    normal = {
      a = { bg = wheat_fox.red, fg = wheat_fox.bg0, gui = 'bold' },
      b = { bg = wheat_fox.bg4, fg = wheat_fox.fg },
      c = { bg = wheat_fox.bg2, fg = wheat_fox.fg },
    },
    -- Insert mode
    insert = {
      a = { bg = wheat_fox.blue, fg = wheat_fox.bg0, gui = 'bold' },
      b = { bg = wheat_fox.bg4, fg = wheat_fox.fg },
      c = { bg = wheat_fox.bg2, fg = wheat_fox.fg },
    },
    -- Visual mode
    visual = {
      a = { bg = wheat_fox.purple, fg = wheat_fox.bg0, gui = 'bold' },
      b = { bg = wheat_fox.bg4, fg = wheat_fox.fg },
      c = { bg = wheat_fox.bg2, fg = wheat_fox.fg },
    },
    -- Replace mode
    replace = {
      a = { bg = wheat_fox.green, fg = wheat_fox.bg0, gui = 'bold' },
      b = { bg = wheat_fox.bg4, fg = wheat_fox.fg },
      c = { bg = wheat_fox.bg2, fg = wheat_fox.fg },
    },
    -- Command mode
    command = {
      a = { bg = wheat_fox.yellow, fg = wheat_fox.bg0, gui = 'bold' },
      b = { bg = wheat_fox.bg4, fg = wheat_fox.fg },
      c = { bg = wheat_fox.bg2, fg = wheat_fox.fg },
    },
    -- Terminal mode
    terminal = {
      a = { bg = wheat_fox.cyan, fg = wheat_fox.bg0, gui = 'bold' },
      b = { bg = wheat_fox.bg4, fg = wheat_fox.fg },
      c = { bg = wheat_fox.bg2, fg = wheat_fox.fg },
    },
    -- Inactive statusline
    inactive = {
      a = { bg = wheat_fox.bg1, fg = wheat_fox.gray },
      b = { bg = wheat_fox.bg1, fg = wheat_fox.gray },
      c = { bg = wheat_fox.bg1, fg = wheat_fox.gray },
    },
  }
  
  return wheat_fox_lualine
end

return M