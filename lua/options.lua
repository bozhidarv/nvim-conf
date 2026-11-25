-- [[ Setting options ]]
-- See `:help vim.o`
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.opt.clipboard = 'unnamedplus'
vim.opt.hidden = true

vim.g.transparent_enabled = false

-- Set terminal to pwsh for windows
if vim.fn.has 'win32' == 1 then
  local powershell_options = {
    shell = 'pwsh',
    shellcmdflag = '-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.Encoding]::UTF8;',
    shellredir = '-RedirectStandardOutput %s -NoNewWindow -Wait',
    shellpipe = '2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode',
    shellquote = '',
    shellxquote = '',
  }

  for option, value in pairs(powershell_options) do
    vim.opt[option] = value
  end
end

vim.o.background = 'dark'

-- vim.o.winborder = 'rounded'

-- Set highlight on search
vim.o.hlsearch = true

-- Make line numbers default
vim.wo.number = true

-- Enable mouse mode
vim.o.mouse = 'a'

vim.o.path = vim.o.path .. ',**'

vim.opt.guicursor = 'a:block,a:blinkon0'

if vim.fn.executable 'rg' then
  vim.o.grepprg = 'rg --vimgrep --smart-case --hidden --engine auto'
  vim.o.grepformat = '%f:%l:%c:%m'
end

--#region Completion (see lua/custom/completion.lua)
vim.o.pumheight = 10
vim.o.completeopt = 'menuone,noinsert,popup,fuzzy'
-- Auto popup while typing. Buffers with an LSP turn this off and use LSP completion instead.
vim.o.autocomplete = true
vim.o.autocompletedelay = 100
vim.o.complete = '.^10,w^5,b^5,u^5'
--#endregion

-- Enable break indent
vim.o.breakindent = true

-- Save undo history
vim.o.undofile = true

-- Case-insensitive searching UNLESS \C or capital in search
vim.o.ignorecase = true
vim.o.smartcase = true

-- Keep signcolumn on by default
vim.wo.signcolumn = 'yes'

-- Set scrolloff
vim.o.scrolloff = 10

-- Decrease update time
vim.o.updatetime = 1000

vim.o.timeout = true
vim.o.timeoutlen = 300

-- Enable cursor line
vim.opt.cursorline = true

vim.o.termguicolors = true
vim.o.relativenumber = true

vim.opt.colorcolumn = '100'
vim.o.laststatus = 3

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.bo.softtabstop = 2

vim.opt.swapfile = false

-- Folding
vim.o.foldcolumn = '1' -- '0' is not bad
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true
vim.o.foldmethod = 'expr'
-- Default to treesitter folding
vim.o.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
