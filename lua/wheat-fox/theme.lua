-- wheat-fox theme definition
local M = {}

function M.get(p)
  local theme = {
    -- Editor colors
    Normal = { fg = p.fg, bg = p.bg0 },
    NormalNC = { fg = p.fg, bg = p.bg0 },
    NormalFloat = { fg = p.fg, bg = p.bg2 },
    FloatBorder = { fg = p.brown, bg = p.bg2 },
    FloatTitle = { fg = p.func, bg = p.bg2, bold = true },

    -- Status line
    StatusLine = { fg = p.fg_subtle, bg = p.bg0 },
    StatusLineNC = { fg = p.fg, bg = p.bg1 },
    TabLine = { fg = p.fg, bg = p.bg1 },
    TabLineFill = { bg = p.bg1 },
    TabLineSel = { fg = p.orange_alt, bg = p.bg1 },

    -- Visual elements
    Visual = { bg = p.visual_bg },
    VisualNOS = { bg = p.visual_bg },

    -- Line numbers and gutters
    LineNr = { fg = p.fg_inactive },
    CursorLineNr = { fg = p.cursor_line_nr },
    SignColumn = { bg = p.bg0 },
    ColorColumn = { bg = p.bg3 },
    CursorColumn = { bg = p.cursor_line },
    CursorLine = { bg = p.cursor_line },

    -- Folds
    Folded = { bg = p.bg3 },
    FoldColumn = { fg = p.fg },

    -- Popups and floating windows
    Pmenu = { fg = p.pmenu_fg, bg = p.bg4 },
    PmenuSel = { bg = p.bg3 },
    PmenuSbar = { bg = p.pmenu_thumb },
    PmenuThumb = { bg = p.pmenu_thumb },
    WildMenu = { fg = p.fg, bg = p.wildmenu_bg },

    -- Search
    Search = { bg = p.search_bg, fg = p.search_fg },
    IncSearch = { reverse = true },
    CurSearch = { bg = p.orange_bright, fg = p.search_fg },
    Substitute = { fg = p.bg0, bg = p.func },

    -- Vertical splits
    VertSplit = { fg = p.fg },
    WinSeparator = { fg = p.win_separator, bg = p.none },

    -- Whitespace
    Whitespace = { fg = p.brown_delimiter },

    -- Special highlights
    NonText = { fg = p.non_text },
    EndOfBuffer = { fg = p.bg0 },
    SpecialKey = { fg = p.non_text },

    -- Title
    Title = { fg = p.fg },

    -- Messages
    ErrorMsg = { fg = p.red },
    WarningMsg = { fg = p.orange },
    ModeMsg = { fg = p.fg_subtle },
    MoreMsg = { fg = p.cyan },
    Question = { fg = p.question, bold = true },

    -- Match brackets/words
    MatchParen = { bg = p.bg4, reverse = true },
    MatchWord = { bg = p.cursor_line },

    -- Spell checking
    SpellBad = { fg = p.error, undercurl = true, sp = p.error },
    SpellCap = { fg = p.cyan_escape, undercurl = true, sp = p.cyan_escape },
    SpellLocal = { fg = p.blue, undercurl = true, sp = p.blue },
    SpellRare = { fg = p.purple, undercurl = true, sp = p.purple },

    -- Diff
    DiffAdd = { bg = p.green_subtle },
    DiffDelete = { bg = p.red_subtle },
    DiffChange = { bg = p.diff_change_bg },
    DiffText = { fg = p.pmenu_fg, bg = p.diff_change_bg },

    -- Git signs
    GitSignsAdd = { fg = p.green_bright },
    GitSignsChange = { fg = p.blue_bright },
    GitSignsDelete = { fg = p.error },
    GitSignsCurrentLineBlame = { fg = p.gray },

    -- Diagnostics
    DiagnosticError = { fg = p.error },
    DiagnosticWarn = { fg = p.yellow },
    DiagnosticInfo = { fg = p.blue },
    DiagnosticHint = { fg = p.green_bright },
    DiagnosticUnderlineError = { sp = p.error, undercurl = true },
    DiagnosticUnderlineWarn = { sp = p.yellow, undercurl = true },
    DiagnosticUnderlineInfo = { sp = p.blue, undercurl = true },
    DiagnosticUnderlineHint = { sp = p.green_bright, undercurl = true },

    -- Syntax highlighting
    Comment = { fg = p.comment, italic = true },

    Constant = { fg = p.green },
    String = { fg = p.orange_bright },
    Character = { fg = p.orange_bright },
    Number = { fg = p.number },
    Boolean = { fg = p.green_bool },
    Float = { fg = p.number },

    Identifier = { fg = p.fg_alt },
    Function = { fg = p.func },

    Statement = { fg = p.keyword },
    Conditional = { fg = p.keyword },
    Repeat = { fg = p.keyword },
    Label = { fg = p.keyword },
    Operator = { fg = p.operator },
    Keyword = { fg = p.keyword, italic = true },
    Exception = { fg = p.keyword },

    PreProc = { fg = p.green },
    Include = { fg = p.keyword },
    Define = { fg = p.keyword },
    Macro = { fg = p.green },
    PreCondit = { fg = p.green },

    Type = { fg = p.yellow_type, italic = true },
    StorageClass = { fg = p.yellow_type },
    Structure = { fg = p.yellow_type },
    Typedef = { fg = p.yellow_type },

    Special = { fg = p.cyan_escape },
    SpecialChar = { fg = p.cyan_escape },
    Tag = { fg = p.green_tag },
    Delimiter = { fg = p.brown },
    SpecialComment = { fg = p.comment, bold = true },
    Debug = { fg = p.func },

    Underlined = { fg = p.green_uri, underline = true },

    Ignore = { fg = p.comment },

    Error = { fg = p.red },

    Todo = { fg = p.yellow, bold = true },

    -- UFO folding
    UfoFoldedEllipsis = { bg = p.fold_ellipsis_bg, fg = p.fold_ellipsis_fg },

    -- Treesitter syntax highlighting
    ["@comment"] = { fg = p.comment, italic = true },
    ["@comment.documentation"] = { fg = p.comment, italic = true },
    ["@comment.tsx"] = { fg = p.comment, italic = true },

    ["@variable"] = { fg = p.fg_alt },
    ["@variable.builtin"] = { fg = p.brown_builtin, italic = true },
    ["@variable.parameter"] = { fg = p.parameter, italic = true },
    ["@variable.member"] = { fg = p.yellow_property },

    ["@constant"] = { fg = p.green },
    ["@constant.builtin"] = { fg = p.green },
    ["@constant.macro"] = { fg = p.green },
    ["@constant.tsx"] = { fg = p.green },

    ["@string"] = { fg = p.orange_bright },
    ["@string.regex"] = { fg = p.purple },
    ["@string.escape"] = { fg = p.cyan_escape },
    ["@string.special"] = { fg = p.cyan_escape },

    ["@character"] = { fg = p.orange_bright },
    ["@number"] = { fg = p.number },
    ["@boolean"] = { fg = p.green_bool },
    ["@float"] = { fg = p.number },

    ["@function"] = { fg = p.func },
    ["@function.builtin"] = { fg = p.func_builtin },
    ["@function.call"] = { fg = p.func },
    ["@function.macro"] = { fg = p.func_builtin },
    ["@function.method"] = { fg = p.func_method, italic = true, bold = false },

    ["@keyword"] = { fg = p.keyword, italic = true },
    ["@keyword.coroutine"] = { fg = p.keyword, italic = true },
    ["@keyword.function"] = { fg = p.keyword, italic = true },
    ["@keyword.operator"] = { fg = p.keyword_operator, italic = true },
    ["@keyword.return"] = { fg = p.keyword, italic = true },

    ["@keyword.conditional"] = { fg = p.keyword, italic = true },
    ["@keyword.repeat"] = { fg = p.keyword, italic = true },
    ["@keyword.exception"] = { fg = p.keyword, italic = true },

    ["@operator"] = { fg = p.operator },
    ["@keyword.import"] = { fg = p.keyword, italic = true },

    ["@punctuation"] = { fg = p.brown },
    ["@punctuation.delimiter"] = { fg = p.brown_delimiter },
    ["@punctuation.bracket"] = { fg = p.brown_punctuation },
    ["@punctuation.special"] = { fg = p.brown },

    ["@constructor"] = { fg = p.yellow_type },
    ["@tag"] = { fg = p.green_tag, bold = false, underline = false },
    ["@tag.attribute"] = { fg = p.attribute, italic = true },
    ["@tag.delimiter"] = { fg = p.brown_delimiter },

    ["@type"] = { fg = p.yellow_type, italic = true, underline = false },
    ["@type.builtin"] = { fg = p.yellow_type_alt, italic = true, underline = false },
    ["@type.qualifier"] = { fg = p.keyword, italic = true },
    ["@type.definition"] = { fg = p.yellow_type, italic = true },
    ["@type.tsx"] = { underline = false },

    ["@attribute"] = { fg = p.attribute },
    ["@property"] = { fg = p.yellow_property, bold = false },

    ["@label"] = { fg = p.keyword },
    ["@none"] = { fg = p.fg },

    ["@conditional"] = { fg = p.keyword, italic = true },
    ["@repeat"] = { fg = p.keyword, italic = true },
    ["@debug"] = { fg = p.func },
    ["@error"] = { fg = p.red },

    ["@parameter"] = { fg = p.parameter, italic = true },

    -- LSP Semantic Tokens
    ["@lsp.type.comment"] = { link = "@comment" },
    ["@lsp.type.keyword"] = { link = "@keyword" },
    ["@lsp.type.namespace"] = { link = "@module" },
    ["@lsp.type.parameter"] = { link = "@variable.parameter" },
    ["@lsp.type.property"] = { link = "@property" },
    ["@lsp.type.variable"] = {},
    ["@lsp.typemod.function.builtin"] = { link = "@function.builtin" },
    ["@lsp.typemod.variable.global"] = { link = "@constant" },

    -- Treesitter specific
    ["@namespace"] = { fg = p.yellow_namespace },
    ["@module"] = { fg = p.yellow_namespace },

    -- HTML specific
    ["@tag.html"] = { fg = p.green_tag, bold = false },
    ["@tag.attribute.html"] = { fg = p.attribute, italic = true },
    ["@text.literal.markdown"] = { fg = p.yellow_literal },
    ["@markup.raw.markdown"] = { fg = p.yellow_literal },
    ["@markup.heading"] = { fg = p.text_title, bold = true },
    ["@markup.strong"] = { fg = p.text_strong, bold = false },
    ["@markup.italic"] = { fg = p.text_emphasis, italic = true },
    ["@markup.list"] = { fg = p.func },
    ["@markup.quote"] = { fg = p.gray_quote, italic = true },
    ["@markup.link"] = { fg = p.green_uri, underline = false },
    ["@markup.link.label"] = { fg = p.attribute },
    ["@markup.link.url"] = { fg = p.green_uri, underline = false },

    -- Markdown specific
    ["@text.title"] = { fg = p.text_title },
    ["@text.quote"] = { fg = p.gray_quote, italic = true },
    ["@text.literal"] = { fg = p.yellow_literal },
    ["@text.strong"] = { fg = p.text_strong, bold = false },
    ["@text.emphasis"] = { fg = p.text_emphasis, italic = true },
    ["@text.uri"] = { fg = p.green_uri, underline = false },
    ["@text.diff.add"] = { fg = p.diff_add },
    ["@text.diff.delete"] = { fg = p.diff_delete },

    -- CSS specific
    ["@property.css"] = { fg = p.yellow_property },
    ["@property.unspecified.css"] = { fg = p.yellow_property },
    ["@type.css"] = { fg = p.yellow_type },
    ["@tag.css"] = { fg = p.green_tag },
    ["@string.escape.css"] = { fg = p.cyan_escape },

    -- JavaScript specific
    ["@constructor.javascript"] = { fg = p.yellow_type },
    ["@function.method.javascript"] = { fg = p.func_method, italic = true },
    ["@property.javascript"] = { fg = p.yellow_property },
    ["@variable.javascript"] = { fg = p.fg_alt },

    -- Python specific
    ["@function.method.python"] = { fg = p.func_method, italic = true },
    ["@property.python"] = { fg = p.yellow_property },
    ["@parameter.python"] = { fg = p.parameter, italic = true },

    -- TSX specific
    ["@property.tsx"] = { fg = p.yellow_property },
    ["@tag.attribute.tsx"] = { fg = p.attribute, italic = true },

    -- Lua specific
    ["@constructor.lua"] = { fg = p.yellow_type },
    ["@field.lua"] = { fg = p.yellow_property },

    -- Terminal
    Terminal = { fg = p.fg, bg = p.bg1 },

    -- QuickFix
    QuickFixLine = { bg = p.bg2 },

    -- Directory
    Directory = { fg = p.fg },
  }

  return theme
end

return M
