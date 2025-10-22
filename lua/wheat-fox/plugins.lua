-- wheat-fox plugin support
local M = {}

function M.get(p)
  local theme = {}
  
  -- NvimTree
  theme.NvimTreeNormal = { fg = p.fg, bg = p.bg1 }
  theme.NvimTreeNormalNC = { fg = p.fg, bg = p.bg1 }
  theme.NvimTreeWinSeparator = { fg = p.bg4, bg = p.bg1 }
  theme.NvimTreeRootFolder = { fg = p.orange, bold = true }
  theme.NvimTreeGitDirty = { fg = p.yellow }
  theme.NvimTreeGitNew = { fg = p.green }
  theme.NvimTreeGitStaged = { fg = p.blue }
  theme.NvimTreeGitDeleted = { fg = p.red }
  theme.NvimTreeSpecialFile = { fg = p.purple, underline = true }
  theme.NvimTreeIndentMarker = { fg = p.bg3 }
  theme.NvimTreeFolderName = { fg = p.blue }
  theme.NvimTreeFolderIcon = { fg = p.cyan }
  theme.NvimTreeOpenedFolderName = { fg = p.blue, bold = true }
  theme.NvimTreeEmptyFolderName = { fg = p.gray }
  
  -- Telescope
  theme.TelescopeNormal = { fg = p.fg, bg = p.bg2 }
  theme.TelescopeBorder = { fg = p.bg4, bg = p.bg2 }
  theme.TelescopePromptNormal = { fg = p.fg, bg = p.bg3 }
  theme.TelescopePromptBorder = { fg = p.blue, bg = p.bg3 }
  theme.TelescopePromptTitle = { fg = p.blue, bg = p.bg3 }
  theme.TelescopePreviewTitle = { fg = p.bg2, bg = p.bg4 }
  theme.TelescopeResultsTitle = { fg = p.bg2, bg = p.bg4 }
  theme.TelescopeSelection = { fg = p.fg, bg = p.bg4 }
  theme.TelescopeMatching = { fg = p.orange }
  theme.TelescopeMultiSelection = { fg = p.cyan }
  theme.TelescopeMultiIcon = { fg = p.cyan }
  
  -- Git signs
  theme.GitSignsAdd = { fg = p.green }
  theme.GitSignsChange = { fg = p.blue }
  theme.GitSignsDelete = { fg = p.red }
  
  -- Git commit
  theme.gitcommitSummary = { fg = p.blue }
  theme.gitcommitOverflow = { fg = p.red }
  
  -- LSP diagnostics in float windows
  theme.LspFloatNormal = { fg = p.fg, bg = p.bg2 }
  theme.LspFloatBorder = { fg = p.blue, bg = p.bg2 }
  
  -- LSP ReferenceText, ReferenceRead, ReferenceWrite
  theme.LspReferenceText = { bg = p.bg3 }
  theme.LspReferenceRead = { bg = p.bg3 }
  theme.LspReferenceWrite = { bg = p.bg3 }
  
  -- WhichKey
  theme.WhichKey = { fg = p.cyan, bold = true }
  theme.WhichKeyGroup = { fg = p.blue }
  theme.WhichKeyDesc = { fg = p.orange }
  theme.WhichKeySeparator = { fg = p.gray }
  theme.WhichKeyValue = { fg = p.fg_dark }
  
  -- Nvim dap
  theme.DapBreakpoint = { fg = p.red }
  theme.DapStopped = { fg = p.green }
  
  -- Indent blankline
  theme.IndentBlanklineContextChar = { fg = p.gray1, nocombine = true }
  theme.IndentBlanklineChar = { fg = p.bg3, nocombine = true }
  
  -- Dashboard
  theme.dashboardHeader = { fg = p.blue }
  theme.dashboardCenter = { fg = p.orange }
  theme.dashboardFooter = { fg = p.green }
  
  -- NERDTree
  theme.NERDTreeDir = { fg = p.blue }
  theme.NERDTreeDirSlash = { fg = p.blue }
  theme.NERDTreeOpenable = { fg = p.cyan }
  theme.NERDTreeClosable = { fg = p.cyan }
  theme.NERDTreeFile = { fg = p.fg }
  theme.NERDTreeExecFile = { fg = p.green }
  theme.NERDTreeLinkTarget = { fg = p.purple }
  theme.NERDTreeHelp = { fg = p.gray }
  
  -- ToggleTerm
  theme.ToggleTermNormal = { fg = p.fg, bg = p.bg1 }
  
  -- Notify
  theme.NotifyERROR = { fg = p.red }
  theme.NotifyWARN = { fg = p.yellow }
  theme.NotifyINFO = { fg = p.blue }
  theme.NotifyDEBUG = { fg = p.gray }
  theme.NotifyTRACE = { fg = p.purple }
  
  -- Hop
  theme.HopNextKey = { fg = p.red, bold = true }
  theme.HopNextKey1 = { fg = p.blue, bold = true }
  theme.HopNextKey2 = { fg = p.cyan }
  theme.HopUnmatched = { fg = p.gray1 }
  
  -- Leap
  theme.LeapMatch = { fg = p.red, underline = true }
  theme.LeapLabelPrimary = { fg = p.red, bold = true, underline = true }
  theme.LeapLabelSecondary = { fg = p.purple, bold = true, underline = true }
  theme.LeapLabelSelected = { fg = p.bg0, bg = p.red, bold = true }
  theme.LeapBackdrop = { fg = p.bg4 }
  
  -- Cmp (completion)
  theme.CmpItemAbbr = { fg = p.fg }
  theme.CmpItemAbbrDeprecated = { fg = p.gray, strikethrough = true }
  theme.CmpItemAbbrMatch = { fg = p.blue, bold = true }
  theme.CmpItemAbbrMatchFuzzy = { fg = p.blue, underline = true }
  theme.CmpItemMenu = { fg = p.gray }
  theme.CmpItemKindVariable = { fg = p.orange }
  theme.CmpItemKindInterface = { fg = p.orange }
  theme.CmpItemKindText = { fg = p.green }
  theme.CmpItemKindFunction = { fg = p.blue }
  theme.CmpItemKindMethod = { fg = p.blue }
  theme.CmpItemKindKeyword = { fg = p.red }
  theme.CmpItemKindProperty = { fg = p.orange }
  theme.CmpItemKindUnit = { fg = p.purple }
  
  -- Treesitter Context
  theme.TreesitterContext = { bg = p.bg3 }
  
  -- Rainbow Delimiters
  theme.RainbowDelimiterRed = { fg = p.red }
  theme.RainbowDelimiterYellow = { fg = p.yellow }
  theme.RainbowDelimiterBlue = { fg = p.blue }
  theme.RainbowDelimiterOrange = { fg = p.orange }
  theme.RainbowDelimiterGreen = { fg = p.green }
  theme.RainbowDelimiterViolet = { fg = p.purple }
  theme.RainbowDelimiterCyan = { fg = p.cyan }
  
  return theme
end

return M