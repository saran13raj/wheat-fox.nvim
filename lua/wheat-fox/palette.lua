-- wheat-fox color palette
local M = {}

-- Fox/wheat inspired color palette
local palette = {
  -- Background colors
  bg0 = "#1c1b1a", -- darkest background
  bg1 = "#2a2826", -- default background
  bg2 = "#363431", -- lighter background
  bg3 = "#43403c", -- selection background
  bg4 = "#4f4c48", -- popup/bg highlight
  
  -- Foreground colors
  fg = "#e6d3a9", -- main text
  fg_dark = "#d4be98", -- slightly darker text
  fg_gutter = "#4a4440", -- gutter text
  
  -- Red colors
  red = "#e66868", -- fox red/orange
  red1 = "#f2856d", -- lighter red
  red2 = "#d45d5d", -- darker red
  
  -- Green colors
  green = "#98bb6c", -- wheat/grain green
  green1 = "#a3c978", -- lighter green
  green2 = "#8da161", -- darker green
  
  -- Yellow colors
  yellow = "#e6c585", -- wheat/gold
  yellow1 = "#f0d090", -- lighter yellow
  yellow2 = "#d4b072", -- darker yellow
  
  -- Blue colors
  blue = "#7fb0da", -- sky blue
  blue1 = "#8ac5e0", -- lighter blue
  blue2 = "#6da0ca", -- darker blue
  
  -- Purple colors
  purple = "#d299d3", -- soft purple
  purple1 = "#d9a2db", -- lighter purple
  purple2 = "#c087c0", -- darker purple
  
  -- Orange colors
  orange = "#e6987a", -- warm orange
  orange1 = "#ecaa8d", -- lighter orange
  orange2 = "#d4866d", -- darker orange
  
  -- Cyan colors
  cyan = "#95d5c7", -- soft cyan
  cyan1 = "#a0dbd0", -- lighter cyan
  cyan2 = "#84c0b8", -- darker cyan
  
  -- Gray colors
  gray = "#7c7c7c", -- neutral gray
  gray1 = "#8a8a8a", -- lighter gray
  gray2 = "#6e6e6e", -- darker gray
  
  -- Special colors
  none = "NONE",
}

function M.get()
  return palette
end

return M