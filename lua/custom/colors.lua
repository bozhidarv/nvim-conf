local colorscheme = 'tomorrow-night'

if vim.g.noplugins ~= true then
  colorscheme = require('utils').colorscheme
end
--#region Transparency
-- Start transparent with TRANSPARENT_BACKGROUND=true, toggle with <leader>uo.
vim.g.transparent_enabled = require('utils').checkTransperancy()
require('tomorrow-night').setup { transparent = vim.g.transparent_enabled }

-- Colorschemes without a transparency option get the backgrounds cleared instead
local function clear_backgrounds()
  if vim.g.transparent_enabled and vim.g.colors_name ~= 'tomorrow-night' then
    vim.api.nvim_set_hl(0, 'Normal', { fg = vim.api.nvim_get_hl(0, { name = 'Normal' }).fg, bg = 'NONE' })
    vim.api.nvim_set_hl(0, 'NormalFloat', { fg = vim.api.nvim_get_hl(0, { name = 'NormalFloat' }).fg, bg = 'NONE' })
  end
end

vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('transparency', { clear = true }),
  callback = clear_backgrounds,
})

vim.keymap.set('n', '<leader>uo', function()
  vim.g.transparent_enabled = not vim.g.transparent_enabled
  require('tomorrow-night').setup { transparent = vim.g.transparent_enabled }
  vim.cmd.colorscheme(vim.g.colors_name) -- reload to apply
  print('Transparency ' .. (vim.g.transparent_enabled and 'enabled' or 'disabled'))
end, { desc = 'Toggle transparent background' })
--#endregion

vim.cmd.colorscheme(colorscheme)

-- [[ Highlight on yank ]]
-- See `:help vim.hl.on_yank()
vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function()
    vim.hl.on_yank()
  end,
  group = vim.api.nvim_create_augroup('YankHighlight', { clear = true }),
  pattern = '*',
})

vim.api.nvim_create_user_command('ToggleBackground', function()
  if vim.o.background == 'dark' then
    vim.o.background = 'light'
  else
    vim.o.background = 'dark'
  end
end, {})
