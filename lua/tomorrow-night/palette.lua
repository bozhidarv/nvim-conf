-- Tomorrow / Tomorrow Night palettes
-- Based on https://github.com/chriskempson/tomorrow-theme

local M = {}

---@class TomorrowNight.Palette
---@field bg string Editor background
---@field bg_dark string Darker background (pickers, sidebars)
---@field line string Current line, floats, statusline
---@field selection string Visual selection, borders
---@field fg string Foreground
---@field comment string Comments, muted text
---@field red string
---@field orange string
---@field yellow string
---@field green string
---@field aqua string
---@field blue string
---@field purple string
---@field border string Near-invisible border used for picker windows

---@type TomorrowNight.Palette
M.dark = {
  bg = '#1d1f21',
  bg_dark = '#17181a',
  line = '#282a2e',
  selection = '#373b41',
  fg = '#c5c8c6',
  comment = '#969896',
  red = '#cc6666',
  orange = '#de935f',
  yellow = '#f0c674',
  green = '#b5bd68',
  aqua = '#8abeb7',
  blue = '#81a2be',
  purple = '#b294bb',
  border = '#1c1d1f',
}

---@type TomorrowNight.Palette
M.light = {
  bg = '#ffffff',
  bg_dark = '#f5f5f5',
  line = '#efefef',
  selection = '#d6d6d6',
  fg = '#4d4d4c',
  comment = '#8e908c',
  red = '#c82829',
  orange = '#f5871f',
  yellow = '#eab700',
  green = '#718c00',
  aqua = '#3e999f',
  blue = '#4271ae',
  purple = '#8959a8',
  border = '#e8e8e8',
}

---Mix `fg` into `bg` by `alpha` (0 = bg, 1 = fg).
---@param fg string '#rrggbb'
---@param bg string '#rrggbb'
---@param alpha number
---@return string
function M.blend(fg, bg, alpha)
  local function rgb(hex)
    return tonumber(hex:sub(2, 3), 16), tonumber(hex:sub(4, 5), 16), tonumber(hex:sub(6, 7), 16)
  end
  local fr, fg_, fb = rgb(fg)
  local br, bg_, bb = rgb(bg)
  local function mix(a, b)
    return math.floor(a * alpha + b * (1 - alpha) + 0.5)
  end
  return ('#%02x%02x%02x'):format(mix(fr, br), mix(fg_, bg_), mix(fb, bb))
end

return M
