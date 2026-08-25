MiniDeps.add {
  source = 'DrKJeff16/project.nvim',
  depends = {
    'ibhagwan/fzf-lua',
  },
}

require('project').setup {
  manual_mode = false,

  lsp = {
    enabled = true,
    ignore = {},
  },

  patterns = { '.git', '_darcs', '.hg', '.bzr', '.svn', 'Makefile', 'package.json' },

  fzf_lua = {
    enabled = true,
  },

  exclude_dirs = {},
  show_hidden = false,
  silent_chdir = true,
  scope_chdir = 'global',
  datapath = vim.fn.stdpath 'data',

}
