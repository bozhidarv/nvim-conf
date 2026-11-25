require 'options'

if vim.g.neovide then
  vim.g.neovide_scale_factor = 1
  vim.g.neovide_refresh_rate = 140
  vim.g.neovide_refresh_rate_idle = 5
  vim.o.guifont = 'JetBrains Mono Frozen,Symbols Nerd Font,Font Awesome 6 Free,Font Awesome 6 Brands,Material Icons:h12' -- text below applies for VimScript
end

if vim.g.noplugins ~= true then
  require 'pack'

  require('mini.icons').setup {
    lsp = {
      ['error'] = { glyph = '󰀨 ', hl = 'LspDiagnosticsDefaultError' },
      ['warn'] = { glyph = ' ', hl = 'LspDiagnosticsDefaultWarning' },
      ['info'] = { glyph = ' ', hl = 'LspDiagnosticsDefaultInformation' },
      ['hint'] = { glyph = '󰌵 ', hl = 'LspDiagnosticsDefaultHint' },
    },
  }

  for _, file in ipairs(vim.fn.readdir(vim.fn.stdpath 'config' .. '/lua/plugins', [[v:val =~ '\.lua$']])) do
    require('plugins.' .. file:gsub('%.lua$', ''))
  end

  require 'custom.lsp'
  require('custom.git_blame').setup()
end

require 'custom.colors'
require 'custom.compile'
require('custom.notes-plugin').setup()

vim.api.nvim_create_autocmd('FileType', {
  pattern = {},
  callback = function()
    pcall(vim.treesitter.start)
  end,
})

vim.opt.statuscolumn = [[%!v:lua.require'custom.statuscol'.statuscolumn()]]

require 'keymaps'
