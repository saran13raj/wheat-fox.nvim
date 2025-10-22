" Register the wheat-fox colorscheme
" Only load if in a GUI or in a terminal that supports 256 colors
if !has('gui_running') && &t_Co < 256
  finish
endif

" Load the colorscheme after everything else to ensure proper loading
if !exists('g:colors_name') || g:colors_name != 'wheat-fox'
  runtime colors/wheat-fox.lua
endif