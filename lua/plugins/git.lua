require('neogit').setup {}
require('custom.branch_name').register_autocmd()

require('mini.diff').setup {
  -- Options for how hunks are visualized
  view = {
    style = 'sign',
    signs = { add = '┃', change = '┋', delete = '' },
    priority = 199,
  },
  source = nil,
  delay = {
    text_change = 200,
  },
  mappings = {
    apply = 'gh',
    reset = 'gH',
    textobject = 'gh',
    goto_prev = '[g',
    goto_next = ']g',
  },
  options = {
    algorithm = 'histogram',
    indent_heuristic = true,
    linematch = 60,
    wrap_goto = false,
  },
}

vim.api.nvim_create_user_command('LazyGitOpen', function(args)
  local opts = {}
  if args.args ~= 'all' and args.args ~= '' then
    opts.args = vim.split(args.args, ' ', { trimempty = true })
  end
  Snacks.lazygit(opts)
end, { nargs = '?' })
