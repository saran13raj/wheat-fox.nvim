-- wheat-fox.lua (dark variant)
-- A warm, earthy fox-inspired colorscheme for Neovim
-- Based on the paddy-wolf color palette

-- Reset highlights
if vim.g.colors_name then
  vim.cmd('hi clear')
end

vim.g.colors_name = 'wheat-fox'

-- Load the theme
require('wheat-fox').colorscheme()