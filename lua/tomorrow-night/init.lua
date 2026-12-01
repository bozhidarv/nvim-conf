-- Tomorrow Night for Neovim
--
-- Usage:
--   require('tomorrow-night').setup { transparent = true } -- optional
--   vim.cmd.colorscheme 'tomorrow-night'
--
-- Follows 'background': `set background=light` switches to the Tomorrow
-- (light) palette.

local M = {}

---@class TomorrowNight.Config
---@field transparent boolean Don't set background colors on main windows
---@field italic_comments boolean
---@field terminal_colors boolean Set `g:terminal_color_*`
---@field on_highlights? fun(hl: table<string, vim.api.keyset.highlight>, c: TomorrowNight.Palette) Edit groups before they are applied
local defaults = {
  transparent = false,
  italic_comments = true,
  terminal_colors = true,
  on_highlights = nil,
}

---@type TomorrowNight.Config
M.config = vim.deepcopy(defaults)

---@param opts? TomorrowNight.Config
function M.setup(opts)
  M.config = vim.tbl_deep_extend('force', vim.deepcopy(defaults), opts or {})
end

---@return TomorrowNight.Palette
function M.palette()
  local p = require 'tomorrow-night.palette'
  return vim.o.background == 'light' and p.light or p.dark
end

local function set_terminal_colors(c)
  local colors = {
    c.bg,
    c.red,
    c.green,
    c.yellow,
    c.blue,
    c.purple,
    c.aqua,
    c.fg,
    c.selection,
    c.red,
    c.green,
    c.yellow,
    c.blue,
    c.purple,
    c.aqua,
    c.fg,
  }
  for i, color in ipairs(colors) do
    vim.g['terminal_color_' .. (i - 1)] = color
  end
end

function M.load()
  if vim.g.colors_name then
    vim.cmd 'highlight clear'
  end
  vim.g.colors_name = 'tomorrow-night'

  local c = M.palette()
  local config = M.config

  local hl = {}
  for _, mod in ipairs { 'base', 'syntax', 'treesitter', 'lsp', 'plugins' } do
    for name, spec in pairs(require('tomorrow-night.groups.' .. mod)(c, config)) do
      hl[name] = spec
    end
  end

  if config.on_highlights then
    config.on_highlights(hl, c)
  end

  for name, spec in pairs(hl) do
    vim.api.nvim_set_hl(0, name, spec)
  end

  if config.terminal_colors then
    set_terminal_colors(c)
  end
end

return M
