-- wheat-fox plugin support
local M = {}

function M.get(p)
  local theme = {}

  -- NvimTree
  theme.NvimTreeNormal = { fg = p.fg, bg = p.bg1 }
  theme.NvimTreeNormalNC = { fg = p.fg, bg = p.bg1 }
  theme.NvimTreeWinSeparator = { fg = p.win_separator, bg = p.bg1 }
  theme.NvimTreeRootFolder = { fg = p.func, bold = true }
  theme.NvimTreeGitDirty = { fg = p.yellow_type, bold = false }
  theme.NvimTreeGitNew = { fg = p.green_bright, bold = false }
  theme.NvimTreeGitStaged = { fg = p.blue_bright, bold = false }
  theme.NvimTreeGitDeleted = { fg = p.error, bold = false }
  theme.NvimTreeSpecialFile = { fg = p.purple, underline = true }
  theme.NvimTreeIndentMarker = { fg = p.brown_delimiter }
  theme.NvimTreeFolderName = { fg = p.blue }
  theme.NvimTreeFolderIcon = { fg = p.cyan_escape }
  theme.NvimTreeOpenedFolderName = { fg = p.blue, bold = true }
  theme.NvimTreeEmptyFolderName = { fg = p.gray }

  -- Telescope
  theme.TelescopeNormal = { fg = p.fg, bg = p.bg2 }
  theme.TelescopeBorder = { fg = p.brown, bg = p.bg2 }
  theme.TelescopePromptNormal = { fg = p.fg, bg = p.bg3 }
  theme.TelescopePromptBorder = { fg = p.blue, bg = p.bg3 }
  theme.TelescopePromptTitle = { fg = p.cursor_line_nr, bg = p.bg3, bold = true }
  theme.TelescopePreviewTitle = { fg = p.fg_alt, bg = p.brown_delimiter }
  theme.TelescopeResultsTitle = { fg = p.fg_alt, bg = p.brown_delimiter }
  theme.TelescopeSelection = { fg = p.fg, bg = p.cursor_line }
  theme.TelescopeMatching = { fg = p.func, bold = true }
  theme.TelescopeMultiSelection = { fg = p.cyan_escape }
  theme.TelescopeMultiIcon = { fg = p.green_bright }

  -- Git signs
  theme.GitSignsAdd = { fg = p.green_bright }
  theme.GitSignsChange = { fg = p.blue_bright }
  theme.GitSignsDelete = { fg = p.error }
  theme.GitSignsCurrentLineBlame = { fg = p.gray }

  -- Git commit
  theme.gitcommitSummary = { fg = p.blue }
  theme.gitcommitOverflow = { fg = p.error }
  theme.gitcommitBranch = { fg = p.green_tag, bold = true }
  theme.gitcommitSelectedFile = { fg = p.green_bright }
  theme.gitcommitDiscardedFile = { fg = p.red }

  -- LSP diagnostics in float windows
  theme.LspFloatNormal = { fg = p.fg, bg = p.bg2 }
  theme.LspFloatBorder = { fg = p.brown, bg = p.bg2 }

  -- LSP ReferenceText, ReferenceRead, ReferenceWrite
  theme.LspReferenceText = { bg = p.cursor_line }
  theme.LspReferenceRead = { bg = p.cursor_line }
  theme.LspReferenceWrite = { bg = p.cursor_line, underline = true }

  -- LSP Signature
  theme.LspSignatureActiveParameter = { fg = p.func, bold = true }

  -- WhichKey
  theme.WhichKey = { fg = p.func, bold = true }
  theme.WhichKeyGroup = { fg = p.green_tag }
  theme.WhichKeyDesc = { fg = p.orange_bright }
  theme.WhichKeySeparator = { fg = p.brown_delimiter }
  theme.WhichKeyValue = { fg = p.fg_subtle }
  theme.WhichKeyFloat = { bg = p.bg2 }

  -- Nvim dap
  theme.DapBreakpoint = { fg = p.error }
  theme.DapStopped = { fg = p.green_bright }
  theme.DapUIVariable = { fg = p.fg_alt }
  theme.DapUIScope = { fg = p.cyan_escape }
  theme.DapUIType = { fg = p.yellow_type }
  theme.DapUIValue = { fg = p.number }
  theme.DapUIModifiedValue = { fg = p.func, bold = true }
  theme.DapUIDecoration = { fg = p.brown }
  theme.DapUIThread = { fg = p.green_tag }
  theme.DapUIStoppedThread = { fg = p.cyan_escape }
  theme.DapUIFrameName = { fg = p.fg }
  theme.DapUISource = { fg = p.purple }
  theme.DapUILineNumber = { fg = p.cursor_line_nr }
  theme.DapUIFloatBorder = { fg = p.brown }

  -- Indent blankline
  theme.IndentBlanklineContextChar = { fg = p.keyword, nocombine = true }
  theme.IndentBlanklineChar = { fg = p.brown_delimiter, nocombine = true }
  theme.IndentBlanklineContextStart = { underline = true }

  -- Dashboard
  theme.DashboardHeader = { fg = p.func }
  theme.DashboardCenter = { fg = p.orange_bright }
  theme.DashboardFooter = { fg = p.green_tag, italic = true }
  theme.DashboardShortCut = { fg = p.cyan_escape }

  -- NERDTree
  theme.NERDTreeDir = { fg = p.blue }
  theme.NERDTreeDirSlash = { fg = p.brown }
  theme.NERDTreeOpenable = { fg = p.cyan_escape }
  theme.NERDTreeClosable = { fg = p.brown_punctuation }
  theme.NERDTreeFile = { fg = p.fg }
  theme.NERDTreeExecFile = { fg = p.green_tag, bold = true }
  theme.NERDTreeLinkTarget = { fg = p.purple }
  theme.NERDTreeHelp = { fg = p.comment, italic = true }

  -- ToggleTerm
  theme.ToggleTermNormal = { fg = p.fg, bg = p.bg1 }
  theme.ToggleTermBorder = { fg = p.brown, bg = p.bg1 }

  -- Notify
  theme.NotifyERRORBorder = { fg = p.red }
  theme.NotifyERRORIcon = { fg = p.error }
  theme.NotifyERRORTitle = { fg = p.error }
  theme.NotifyWARNBorder = { fg = p.orange }
  theme.NotifyWARNIcon = { fg = p.yellow }
  theme.NotifyWARNTitle = { fg = p.yellow }
  theme.NotifyINFOBorder = { fg = p.blue }
  theme.NotifyINFOIcon = { fg = p.blue }
  theme.NotifyINFOTitle = { fg = p.blue }
  theme.NotifyDEBUGBorder = { fg = p.gray }
  theme.NotifyDEBUGIcon = { fg = p.comment }
  theme.NotifyDEBUGTitle = { fg = p.gray }
  theme.NotifyTRACEBorder = { fg = p.purple }
  theme.NotifyTRACEIcon = { fg = p.purple }
  theme.NotifyTRACETitle = { fg = p.purple }

  -- Hop
  theme.HopNextKey = { fg = p.error, bold = true, underline = true }
  theme.HopNextKey1 = { fg = p.func, bold = true }
  theme.HopNextKey2 = { fg = p.cyan_escape }
  theme.HopUnmatched = { fg = p.comment }

  -- Leap
  theme.LeapMatch = { fg = p.search_bg, bg = p.search_fg, bold = true }
  theme.LeapLabelPrimary = { fg = p.error, bold = true, underline = true }
  theme.LeapLabelSecondary = { fg = p.func, bold = true, underline = true }
  theme.LeapLabelSelected = { fg = p.bg0, bg = p.green_bright, bold = true }
  theme.LeapBackdrop = { fg = p.comment }

  -- Cmp (completion)
  theme.CmpItemAbbr = { fg = p.fg }
  theme.CmpItemAbbrDeprecated = { fg = p.gray, strikethrough = true }
  theme.CmpItemAbbrMatch = { fg = p.search_bg, bold = true }
  theme.CmpItemAbbrMatchFuzzy = { fg = p.cyan_escape, underline = true }
  theme.CmpItemMenu = { fg = p.comment, italic = true }
  theme.CmpItemKindVariable = { fg = p.fg_alt }
  theme.CmpItemKindInterface = { fg = p.yellow_type, italic = true }
  theme.CmpItemKindText = { fg = p.orange_bright }
  theme.CmpItemKindFunction = { fg = p.func }
  theme.CmpItemKindMethod = { fg = p.func_method, italic = true }
  theme.CmpItemKindKeyword = { fg = p.keyword, italic = true }
  theme.CmpItemKindProperty = { fg = p.yellow_property }
  theme.CmpItemKindUnit = { fg = p.number }
  theme.CmpItemKindField = { fg = p.attribute }
  theme.CmpItemKindClass = { fg = p.yellow_type }
  theme.CmpItemKindModule = { fg = p.yellow_namespace }
  theme.CmpItemKindConstructor = { fg = p.func_builtin }
  theme.CmpItemKindEnum = { fg = p.yellow_type }
  theme.CmpItemKindSnippet = { fg = p.green_tag }
  theme.CmpItemKindConstant = { fg = p.green }
  theme.CmpItemKindStruct = { fg = p.yellow_type }
  theme.CmpItemKindOperator = { fg = p.operator }

  -- Treesitter Context
  theme.TreesitterContext = { bg = p.bg3 }
  theme.TreesitterContextLineNumber = { fg = p.cursor_line_nr, bg = p.bg3 }

  -- Rainbow Delimiters
  theme.RainbowDelimiterRed = { fg = p.error }
  theme.RainbowDelimiterYellow = { fg = p.yellow_type }
  theme.RainbowDelimiterBlue = { fg = p.blue }
  theme.RainbowDelimiterOrange = { fg = p.func }
  theme.RainbowDelimiterGreen = { fg = p.green_tag }
  theme.RainbowDelimiterViolet = { fg = p.purple }
  theme.RainbowDelimiterCyan = { fg = p.cyan_escape }

  -- Neogit
  theme.NeogitDiffAdd = { fg = p.green_bright }
  theme.NeogitDiffDelete = { fg = p.error }
  theme.NeogitDiffAddHighlight = { bg = p.neogit_add }
  theme.NeogitDiffDeleteHighlight = { bg = p.neogit_delete }
  theme.NeogitDiffContextHighlight = { bg = p.neogit_context }
  theme.NeogitHunkHeader = { fg = p.fg_subtle, bg = p.bg3 }
  theme.NeogitHunkHeaderHighlight = { fg = p.fg, bg = p.bg3, bold = true }

  -- Lazy.nvim
  theme.LazyProgressDone = { fg = p.green_bright, bold = true }
  theme.LazyProgressTodo = { fg = p.brown_delimiter }
  theme.LazyButton = { bg = p.bg3 }
  theme.LazyButtonActive = { bg = p.cursor_line, bold = true }
  theme.LazyH1 = { fg = p.func, bg = p.bg3, bold = true }
  theme.LazyH2 = { fg = p.green_tag, bold = true }
  theme.LazySpecial = { fg = p.cyan_escape }
  theme.LazyDir = { fg = p.attribute }
  theme.LazyUrl = { fg = p.green_uri, underline = false }
  theme.LazyCommit = { fg = p.yellow_literal }
  theme.LazyNoCond = { fg = p.red }
  theme.LazyLocal = { fg = p.purple }

  -- Mason
  theme.MasonHeader = { fg = p.bg0, bg = p.func, bold = true }
  theme.MasonHighlight = { fg = p.cyan_escape }
  theme.MasonHighlightBlock = { fg = p.bg0, bg = p.green_tag }
  theme.MasonMuted = { fg = p.comment }
  theme.MasonMutedBlock = { bg = p.bg3 }

  -- Noice
  theme.NoicePopupmenu = { fg = p.fg, bg = p.bg2 }
  theme.NoicePopupmenuBorder = { fg = p.brown, bg = p.bg2 }
  theme.NoicePopupmenuSelected = { bg = p.cursor_line }
  theme.NoiceCmdlinePopup = { fg = p.fg, bg = p.bg2 }
  theme.NoiceCmdlinePopupBorder = { fg = p.brown, bg = p.bg2 }
  theme.NoiceCmdlineIcon = { fg = p.func }

  return theme
end

return M

