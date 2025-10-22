-- wheat-fox theme definition
local M = {}

function M.get(p)
  local theme = {
    -- Editor colors
    Normal = { fg = p.fg, bg = p.bg1 },
    NormalNC = { fg = p.fg, bg = p.bg0 },
    NormalFloat = { fg = p.fg, bg = p.bg2 },
    FloatBorder = { fg = p.blue, bg = p.bg2 },
    FloatTitle = { fg = p.orange, bg = p.bg2, bold = true },
    
    -- Status line
    StatusLine = { fg = p.fg, bg = p.bg2 },
    StatusLineNC = { fg = p.gray, bg = p.bg0 },
    TabLine = { fg = p.fg_dark, bg = p.bg2 },
    TabLineFill = { bg = p.bg2 },
    TabLineSel = { fg = p.bg0, bg = p.orange, bold = true },
    
    -- Visual elements
    Visual = { bg = p.bg3 },
    VisualNOS = { bg = p.bg3 },
    
    -- Line numbers and gutters
    LineNr = { fg = p.bg4 },
    CursorLineNr = { fg = p.yellow, bg = p.bg2 },
    SignColumn = { bg = p.bg1 },
    ColorColumn = { bg = p.bg2 },
    CursorColumn = { bg = p.bg2 },
    CursorLine = { bg = p.bg2 },
    
    -- Folds
    Folded = { fg = p.gray, bg = p.bg2 },
    FoldColumn = { fg = p.gray, bg = p.bg2 },
    
    -- Popups and floating windows
    Pmenu = { fg = p.fg, bg = p.bg2 },
    PmenuSel = { fg = p.bg0, bg = p.blue },
    PmenuSbar = { bg = p.bg3 },
    PmenuThumb = { bg = p.gray },
    WildMenu = { fg = p.bg0, bg = p.blue },
    
    -- Search
    Search = { fg = p.bg0, bg = p.yellow },
    IncSearch = { fg = p.bg0, bg = p.orange },
    CurSearch = { fg = p.bg0, bg = p.orange },
    Substitute = { fg = p.bg0, bg = p.red },
    
    -- Vertical splits
    VertSplit = { fg = p.bg4, bg = p.none },
    
    -- Whitespace
    Whitespace = { fg = p.bg3 },
    
    -- Special highlights
    NonText = { fg = p.bg3 },
    EndOfBuffer = { fg = p.bg1 },
    SpecialKey = { fg = p.bg3 },
    
    -- Title
    Title = { fg = p.orange, bold = true },
    
    -- Messages
    ErrorMsg = { fg = p.red, bg = p.bg2, bold = true },
    WarningMsg = { fg = p.yellow, bg = p.bg2, bold = true },
    ModeMsg = { fg = p.blue, bold = true },
    MoreMsg = { fg = p.blue, bold = true },
    Question = { fg = p.cyan, bold = true },
    
    -- Match brackets/words
    MatchParen = { fg = p.bg0, bg = p.blue, bold = true },
    MatchWord = { bg = p.bg3 },
    
    -- Spell checking
    SpellBad = { fg = p.red, undercurl = true, sp = p.red },
    SpellCap = { fg = p.cyan, undercurl = true, sp = p.cyan },
    SpellLocal = { fg = p.blue, undercurl = true, sp = p.blue },
    SpellRare = { fg = p.purple, undercurl = true, sp = p.purple },
    
    -- Diff
    DiffAdd = { bg = p.bg2 },
    DiffChange = { bg = p.bg2 },
    DiffDelete = { bg = p.bg2 },
    DiffText = { bg = p.bg4 },
    
    -- Git signs
    GitSignsAdd = { fg = p.green },
    GitSignsChange = { fg = p.blue },
    GitSignsDelete = { fg = p.red },
    
    -- Diagnostics
    DiagnosticError = { fg = p.red },
    DiagnosticWarn = { fg = p.yellow },
    DiagnosticInfo = { fg = p.blue },
    DiagnosticHint = { fg = p.cyan },
    DiagnosticUnderlineError = { sp = p.red, undercurl = true },
    DiagnosticUnderlineWarn = { sp = p.yellow, undercurl = true },
    DiagnosticUnderlineInfo = { sp = p.blue, undercurl = true },
    DiagnosticUnderlineHint = { sp = p.cyan, undercurl = true },
    
    -- Syntax highlighting
    Comment = { fg = p.gray, italic = true },
    
    Constant = { fg = p.cyan },
    String = { fg = p.green },
    Character = { fg = p.green },
    Number = { fg = p.purple },
    Boolean = { fg = p.purple, bold = true },
    Float = { fg = p.purple },
    
    Identifier = { fg = p.orange },
    Function = { fg = p.blue },
    
    Statement = { fg = p.red },
    Conditional = { fg = p.red },
    Repeat = { fg = p.red },
    Label = { fg = p.red },
    Operator = { fg = p.orange },
    Keyword = { fg = p.red },
    Exception = { fg = p.red },
    
    PreProc = { fg = p.cyan },
    Include = { fg = p.red },
    Define = { fg = p.red },
    Macro = { fg = p.cyan },
    PreCondit = { fg = p.cyan },
    
    Type = { fg = p.yellow },
    StorageClass = { fg = p.orange },
    Structure = { fg = p.blue },
    Typedef = { fg = p.yellow },
    
    Special = { fg = p.cyan },
    SpecialChar = { fg = p.cyan },
    Tag = { fg = p.cyan },
    Delimiter = { fg = p.fg },
    SpecialComment = { fg = p.gray, bold = true },
    Debug = { fg = p.orange },
    
    Underlined = { fg = p.cyan, underline = true },
    
    Ignore = { fg = p.gray },
    
    Error = { fg = p.red, bg = p.bg2, bold = true },
    
    Todo = { fg = p.yellow, bg = p.bg2, bold = true },
    
    -- Treesitter syntax highlighting
    ["@comment"] = { fg = p.gray, italic = true },
    ["@comment.documentation"] = { fg = p.gray1, italic = true },
    
    ["@variable"] = { fg = p.fg },
    ["@variable.builtin"] = { fg = p.red, italic = true },
    ["@variable.parameter"] = { fg = p.orange },
    ["@variable.member"] = { fg = p.fg },
    
    ["@constant"] = { fg = p.cyan },
    ["@constant.builtin"] = { fg = p.red, italic = true },
    ["@constant.macro"] = { fg = p.cyan },
    
    ["@string"] = { fg = p.green },
    ["@string.regex"] = { fg = p.green1 },
    ["@string.escape"] = { fg = p.cyan },
    ["@string.special"] = { fg = p.cyan },
    
    ["@character"] = { fg = p.green },
    ["@number"] = { fg = p.purple },
    ["@boolean"] = { fg = p.purple, bold = true },
    ["@float"] = { fg = p.purple },
    
    ["@function"] = { fg = p.blue },
    ["@function.builtin"] = { fg = p.red, italic = true },
    ["@function.call"] = { fg = p.blue },
    ["@function.macro"] = { fg = p.red },
    
    ["@keyword"] = { fg = p.red },
    ["@keyword.coroutine"] = { fg = p.red, italic = true },
    ["@keyword.function"] = { fg = p.red },
    ["@keyword.operator"] = { fg = p.orange },
    ["@keyword.return"] = { fg = p.red },
    
    ["@keyword.conditional"] = { fg = p.red },
    ["@keyword.repeat"] = { fg = p.red },
    ["@keyword.exception"] = { fg = p.red },
    
    ["@operator"] = { fg = p.orange },
    ["@keyword.import"] = { fg = p.red },
    
    ["@punctuation.delimiter"] = { fg = p.gray2 },
    ["@punctuation.bracket"] = { fg = p.fg },
    ["@punctuation.special"] = { fg = p.cyan },
    
    ["@constructor"] = { fg = p.blue },
    ["@tag"] = { fg = p.red },
    ["@tag.attribute"] = { fg = p.yellow },
    ["@tag.delimiter"] = { fg = p.gray2 },
    
    ["@type"] = { fg = p.yellow },
    ["@type.builtin"] = { fg = p.yellow, italic = true },
    ["@type.qualifier"] = { fg = p.red },
    ["@type.definition"] = { fg = p.yellow },
    
    ["@attribute"] = { fg = p.cyan },
    ["@property"] = { fg = p.orange },
    
    ["@label"] = { fg = p.blue },
    ["@none"] = { fg = p.fg },
    
    ["@conditional"] = { fg = p.red },
    ["@repeat"] = { fg = p.red },
    ["@debug"] = { fg = p.orange },
    ["@error"] = { fg = p.red },
    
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
    ["@namespace"] = { fg = p.cyan, italic = true },
    ["@module"] = { fg = p.cyan, italic = true },
    
    -- HTML specific
    ["@tag.html"] = { fg = p.red },
    ["@tag.attribute.html"] = { fg = p.yellow },
    ["@text.literal.markdown"] = { fg = p.green },
    ["@markup.raw.markdown"] = { fg = p.cyan },
    ["@markup.heading"] = { fg = p.orange, bold = true },
    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.list"] = { fg = p.red },
    ["@markup.quote"] = { fg = p.gray },
    ["@markup.link"] = { fg = p.blue, underline = true },
    ["@markup.link.label"] = { fg = p.yellow },
    ["@markup.link.url"] = { fg = p.cyan, underline = true },
    
    -- CSS specific
    ["@property.css"] = { fg = p.orange },
    ["@property.unspecified.css"] = { fg = p.orange },
    ["@type.css"] = { fg = p.yellow },
    ["@tag.css"] = { fg = p.blue },
    ["@string.escape.css"] = { fg = p.cyan },
    
    -- JavaScript specific
    ["@constructor.javascript"] = { fg = p.blue },
    ["@function.method.javascript"] = { fg = p.blue },
    ["@property.javascript"] = { fg = p.orange },
    ["@variable.javascript"] = { fg = p.fg },
    
    -- Python specific
    ["@function.method.python"] = { fg = p.blue },
    ["@property.python"] = { fg = p.orange },
    ["@parameter.python"] = { fg = p.orange },
    
    -- TSX specific
    ["@property.tsx"] = { fg = p.orange },
    ["@tag.attribute.tsx"] = { fg = p.yellow },
    
    -- Lua specific
    ["@constructor.lua"] = { fg = p.blue },
    ["@field.lua"] = { fg = p.orange },
  }
  
  return theme
end

return M