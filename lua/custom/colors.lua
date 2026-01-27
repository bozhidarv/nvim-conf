local colorscheme = 'tomorrow-night'

if vim.g.noplugins ~= true then
  colorscheme = require('utils').colorscheme
end
vim.cmd.colorscheme(colorscheme)

local isTransparent = require('utils').checkTransperancy

if isTransparent() then
  vim.api.nvim_set_hl(0, 'Normal', { bg = 'none' })
  vim.api.nvim_set_hl(0, 'NormalFloat', { bg = 'none' })
end

local colors_bg = vim.api.nvim_get_hl(0, {
  name = 'Normal'
}).bg

function ToggleTransparency()
  vim.g.transparent_enabled = not vim.g.transparent_enabled

  local bg = vim.g.transparent_enabled and 'NONE' or colors_bg

  vim.api.nvim_set_hl(0, 'Normal', { bg = bg })
  -- vim.api.nvim_set_hl(0, 'NormalFloat', { bg =  })

  print('Transparency ' .. (vim.g.transparent_enabled and 'enabled' or 'disabled'))
end

if colorscheme == 'tomorrow-night' then
  vim.keymap.set('n', '<leader>uo', ToggleTransparency)
end

-- [[ Highlight on yank ]]
-- See `:help vim.highlight.on_yank()
vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function()
    vim.highlight.on_yank()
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

