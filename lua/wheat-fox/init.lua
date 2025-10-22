-- wheat-fox theme initialization
local M = {}

-- Default configuration
local defaults = {
  transparent = false,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    conditionals = { italic = true },
    loops = { italic = true },
    functions = {},
    keywords = { italic = true },
    strings = {},
    variables = {},
    numbers = {},
    booleans = {},
    properties = {},
    types = { italic = true },
    operators = {},
  },
  sidebars = { "qf", "help", "NvimTree", "neo-tree" },
  floats = { "help", "terminal", "packer", "lazy" },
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
  -- Reset colors
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.g.colors_name = "wheat-fox"

  -- Initialize colors
  local palette = require("wheat-fox.palette").get()
  local theme = require("wheat-fox.theme").get(palette)
  local plugin_theme = require("wheat-fox.plugins").get(palette)

  -- Apply style overrides from config
  local function apply_styles(group_name, base_settings)
    local settings = vim.deepcopy(base_settings)

    -- Apply comment styles
    if group_name:match("^@?[Cc]omment") and M.config.options.styles.comments then
      settings = vim.tbl_extend("force", settings, M.config.options.styles.comments)
    end

    -- Apply conditional styles
    if group_name:match("[Cc]onditional") and M.config.options.styles.conditionals then
      settings = vim.tbl_extend("force", settings, M.config.options.styles.conditionals)
    end

    -- Apply loop styles
    if group_name:match("[Rr]epeat") and M.config.options.styles.loops then
      settings = vim.tbl_extend("force", settings, M.config.options.styles.loops)
    end

    -- Apply function styles
    if group_name:match("[Ff]unction") and M.config.options.styles.functions then
      settings = vim.tbl_extend("force", settings, M.config.options.styles.functions)
    end

    -- Apply keyword styles
    if group_name:match("[Kk]eyword") and M.config.options.styles.keywords then
      settings = vim.tbl_extend("force", settings, M.config.options.styles.keywords)
    end

    -- Apply string styles
    if group_name:match("[Ss]tring") and M.config.options.styles.strings then
      settings = vim.tbl_extend("force", settings, M.config.options.styles.strings)
    end

    -- Apply variable styles
    if group_name:match("[Vv]ariable") and M.config.options.styles.variables then
      settings = vim.tbl_extend("force", settings, M.config.options.styles.variables)
    end

    -- Apply number styles
    if group_name:match("[Nn]umber") or group_name:match("[Ff]loat") then
      if M.config.options.styles.numbers then
        settings = vim.tbl_extend("force", settings, M.config.options.styles.numbers)
      end
    end

    -- Apply boolean styles
    if group_name:match("[Bb]oolean") and M.config.options.styles.booleans then
      settings = vim.tbl_extend("force", settings, M.config.options.styles.booleans)
    end

    -- Apply property styles
    if group_name:match("[Pp]roperty") and M.config.options.styles.properties then
      settings = vim.tbl_extend("force", settings, M.config.options.styles.properties)
    end

    -- Apply type styles
    if group_name:match("[Tt]ype") and M.config.options.styles.types then
      settings = vim.tbl_extend("force", settings, M.config.options.styles.types)
    end

    -- Apply operator styles
    if group_name:match("[Oo]perator") and M.config.options.styles.operators then
      settings = vim.tbl_extend("force", settings, M.config.options.styles.operators)
    end

    return settings
  end

  -- Merge theme and plugin highlights
  for group, settings in pairs(theme) do
    local final_settings = apply_styles(group, settings)
    vim.api.nvim_set_hl(0, group, final_settings)
  end

  for group, settings in pairs(plugin_theme) do
    local final_settings = apply_styles(group, settings)
    vim.api.nvim_set_hl(0, group, final_settings)
  end

  -- Apply terminal colors if enabled (ANSI colors for Paddy Wolf)
  if M.config.options.terminal_colors then
    -- Dark colors (0-7)
    vim.g.terminal_color_0 = palette.bg0 -- Black: #0D0C0C
    vim.g.terminal_color_1 = palette.error -- Red: #F43E5C
    vim.g.terminal_color_2 = palette.green_tag -- Green: #13a570
    vim.g.terminal_color_3 = palette.yellow_type -- Yellow: #c29a46
    vim.g.terminal_color_4 = palette.blue -- Blue: #6394bf
    vim.g.terminal_color_5 = palette.purple -- Magenta: #bb75ac
    vim.g.terminal_color_6 = palette.cyan_escape -- Cyan: #62a594
    vim.g.terminal_color_7 = palette.fg -- White: #dcbd9d

    -- Bright colors (8-15)
    vim.g.terminal_color_8 = palette.comment -- Bright Black: #5a554f
    vim.g.terminal_color_9 = palette.red -- Bright Red: #c71726
    vim.g.terminal_color_10 = palette.green_bright -- Bright Green: #27D797
    vim.g.terminal_color_11 = palette.yellow -- Bright Yellow: #faf18e
    vim.g.terminal_color_12 = palette.blue_bright -- Bright Blue: #2ee2fa
    vim.g.terminal_color_13 = palette.text_title -- Bright Magenta: #da5656
    vim.g.terminal_color_14 = palette.cyan -- Bright Cyan: #73b4ac
    vim.g.terminal_color_15 = palette.fg_alt -- Bright White: #e9cbb2
  end

  -- Handle transparency option
  if M.config.options.transparent then
    vim.api.nvim_set_hl(0, "Normal", { fg = palette.fg, bg = "NONE" })
    vim.api.nvim_set_hl(0, "NormalNC", { fg = palette.fg, bg = "NONE" })
    vim.api.nvim_set_hl(0, "SignColumn", { bg = "NONE" })
    vim.api.nvim_set_hl(0, "LineNr", { fg = palette.fg_inactive, bg = "NONE" })
    vim.api.nvim_set_hl(0, "Folded", { fg = palette.comment, bg = "NONE" })
    vim.api.nvim_set_hl(0, "FoldColumn", { fg = palette.fg, bg = "NONE" })
    vim.api.nvim_set_hl(0, "VertSplit", { fg = palette.fg, bg = "NONE" })
    vim.api.nvim_set_hl(0, "WinSeparator", { fg = palette.win_separator, bg = "NONE" })

    -- Handle sidebars
    for _, sidebar in ipairs(M.config.options.sidebars) do
      if sidebar == "qf" then
        vim.api.nvim_set_hl(0, "QuickFixLine", { bg = "NONE" })
      elseif sidebar == "help" then
        vim.api.nvim_set_hl(0, "helpCommand", { bg = "NONE" })
      elseif sidebar == "NvimTree" then
        vim.api.nvim_set_hl(0, "NvimTreeNormal", { fg = palette.fg, bg = "NONE" })
        vim.api.nvim_set_hl(0, "NvimTreeNormalNC", { fg = palette.fg, bg = "NONE" })
      elseif sidebar == "neo-tree" then
        vim.api.nvim_set_hl(0, "NeoTreeNormal", { fg = palette.fg, bg = "NONE" })
        vim.api.nvim_set_hl(0, "NeoTreeNormalNC", { fg = palette.fg, bg = "NONE" })
      end
    end

    -- Handle floats
    for _, float in ipairs(M.config.options.floats) do
      if float == "help" or float == "terminal" or float == "packer" or float == "lazy" then
        vim.api.nvim_set_hl(0, "NormalFloat", { fg = palette.fg, bg = "NONE" })
        vim.api.nvim_set_hl(0, "FloatBorder", { fg = palette.brown, bg = "NONE" })
      end
    end
  else
    -- Ensure backgrounds are set when not transparent
    vim.api.nvim_set_hl(0, "Normal", { fg = palette.fg, bg = palette.bg0 })
    vim.api.nvim_set_hl(0, "NormalNC", { fg = palette.fg, bg = palette.bg0 })
  end
end

--- Load wrapper for vim.cmd
function M.load()
  M.colorscheme()
end

return M

