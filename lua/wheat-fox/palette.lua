-- wheat-fox color palette
local M = {}

-- Paddy Wolf inspired color palette extracted from your theme
local palette = {
  -- Background colors
  bg0 = "#0D0C0C", -- main background (Normal)
  bg1 = "#221f1e", -- secondary background (StatusLineNC, TabLine, Terminal)
  bg2 = "#292524", -- float/popup background (NormalFloat, QuickFixLine)
  bg3 = "#22242e", -- selection/fold background (PmenuSel, Folded, ColorColumn)
  bg4 = "#000000", -- darkest background (Pmenu, MatchParen)

  -- Cursor and line colors
  cursor_line = "#062d2d", -- CursorLine background
  visual_bg = "#33312e", -- Visual mode background
  search_bg = "#72f1b8", -- Search background
  search_fg = "#000000", -- Search foreground

  -- Foreground colors
  fg = "#dcbd9d", -- main text (Normal)
  fg_alt = "#e9cbb2", -- alternative foreground (Identifier, variable)
  fg_subtle = "#ad978d", -- subtle text (StatusLine, ModeMsg)
  fg_inactive = "#5e5a58", -- inactive text (LineNr)

  -- Special UI colors
  cursor_line_nr = "#9aaa47", -- CursorLineNr
  win_separator = "#4c4c4c", -- WinSeparator
  non_text = "#8d8985", -- NonText, SpecialKey
  pmenu_fg = "#D5D8DA", -- Pmenu foreground
  pmenu_thumb = "#6C6F93", -- PmenuSbar, PmenuThumb

  -- Red/Error colors
  red = "#c71726", -- ErrorMsg
  red_subtle = "#4d0914", -- DiffDelete background
  error = "#F43E5C", -- DiagnosticError, GitSignsDelete

  -- Orange colors
  orange = "#e98842", -- WarningMsg
  orange_bright = "#e98b48", -- @string
  orange_alt = "#fcc9b5", -- TabLineSel

  -- Green colors
  green = "#2db889", -- Constant
  green_bright = "#27D797", -- GitSignsAdd, DiagnosticHint
  green_subtle = "#102922", -- DiffAdd background
  green_bool = "#73ac35", -- @boolean
  green_tag = "#13a570", -- @tag
  green_uri = "#5ece91", -- @text.uri

  -- Yellow colors
  yellow = "#faf18e", -- DiagnosticWarn
  yellow_type = "#c29a46", -- @type
  yellow_type_alt = "#b87926", -- @type.builtin
  yellow_namespace = "#a8a769", -- @namespace
  yellow_property = "#be9233", -- @property
  yellow_literal = "#9aad66", -- @text.literal

  -- Blue colors
  blue = "#6394bf", -- DiagnosticInfo
  blue_bright = "#2ee2fa", -- GitSignsChange
  cyan = "#73b4ac", -- MoreMsg
  cyan_escape = "#62a594", -- @string.escape

  -- Brown/Tan colors (fox theme)
  brown = "#ac826e", -- Delimiter
  brown_punctuation = "#a1866f", -- @punctuation.bracket
  brown_delimiter = "#614d40", -- @punctuation.delimiter
  brown_builtin = "#b38967", -- @variable.builtin

  -- Function colors
  func = "#d86f50", -- @function
  func_builtin = "#c96648", -- @function.builtin
  func_method = "#e27554", -- @function.method

  -- Parameter/attribute colors
  parameter = "#ce8365", -- @parameter
  attribute = "#d68d59", -- @tag.attribute

  -- Keyword colors
  keyword = "#9a958d", -- @keyword
  keyword_operator = "#b16b6b", -- @keyword.operator

  -- Number/operator colors
  number = "#d1735b", -- @number
  operator = "#b87e76", -- Operator

  -- Purple/regex colors
  purple = "#bb75ac", -- @string.regex

  -- Question/wildmenu colors
  question = "#80bb2e", -- Question
  wildmenu_bg = "#6d9231", -- WildMenu background

  -- Comment colors
  comment = "#5a554f", -- @comment

  -- Gray colors
  gray = "#666666", -- GitSignsCurrentLineBlame
  gray_quote = "#65737E", -- @text.quote

  -- Diff colors
  diff_add = "#C3E88D", -- @text.diff.add
  diff_delete = "#FF5370", -- @text.diff.delete
  diff_change_bg = "#22242e", -- DiffChange background

  -- Neogit specific
  neogit_add = "#14342b", -- NeogitDiffAddHighlight
  neogit_delete = "#650d1b", -- NeogitDiffDeleteHighlight
  neogit_context = "#1C1E26", -- NeogitDiffContextHighlight

  -- Text emphasis colors
  text_title = "#da5656", -- @text.title
  text_strong = "#e9ded7", -- @text.strong
  text_emphasis = "#ddc2a8", -- @text.emphasis

  -- Fold/UI element
  fold_ellipsis_bg = "#dcbd9d", -- UfoFoldedEllipsis background
  fold_ellipsis_fg = "#221f1e", -- UfoFoldedEllipsis foreground

  -- Special value
  none = "NONE",
}

function M.get()
  return palette
end

return M
