-- Plugin list for the built-in package manager (`:h vim.pack`).
--
-- Everything is declared in a single `vim.pack.add()` call so that a fresh
-- install clones all plugins in parallel. Plugin files in `lua/plugins/` only
-- configure what is installed here.
--
-- Plugins live in `stdpath('data')/site/pack/core/opt/` and their revisions are
-- recorded in `nvim-pack-lock.json` next to `init.lua` (commit it).
--
-- `vim.pack` has no `depends`: dependencies are simply listed before the
-- plugins that need them.

local gh = function(repo)
  return 'https://github.com/' .. repo
end

-- Build hooks. Must be defined *before* `vim.pack.add()` so they fire on install.
vim.api.nvim_create_autocmd('PackChanged', {
  group = vim.api.nvim_create_augroup('pack-hooks', { clear = true }),
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if kind ~= 'install' and kind ~= 'update' then
      return
    end

    if name == 'nvim-treesitter' then
      if not ev.data.active then
        vim.cmd.packadd 'nvim-treesitter'
      end
      vim.cmd 'TSUpdate'
    end
  end,
})

vim.pack.add {
  -- Core / shared dependencies
  gh 'nvim-mini/mini.nvim',
  gh 'nvim-lua/plenary.nvim',
  gh 'nvim-neotest/nvim-nio',
  gh 'folke/snacks.nvim',

  -- Colorschemes (plus the local `colors/tomorrow-night.lua`)
  gh 'navarasu/onedark.nvim',

  -- Navigation / UI
  gh 'ibhagwan/fzf-lua',
  gh 'stevearc/oil.nvim',
  gh 'stevearc/quicker.nvim',
  gh 'otavioschwanck/arrow.nvim',
  gh 'smart-splits-nvim/backend-tmux',
  gh 'smart-splits-nvim/smart-splits.nvim',
  gh 'DrKJeff16/project.nvim',

  -- Treesitter
  { src = gh 'nvim-treesitter/nvim-treesitter', version = 'main' },
  { src = gh 'nvim-treesitter/nvim-treesitter-textobjects', version = 'main' },
  gh 'nvim-treesitter/nvim-treesitter-context',
  gh 'OXY2DEV/markview.nvim',

  -- LSP / formatting / linting
  gh 'neovim/nvim-lspconfig',
  gh 'mfussenegger/nvim-jdtls',
  'https://gitlab.com/schrieveslaach/sonarlint.nvim',
  gh 'mason-org/mason.nvim',
  gh 'stevearc/conform.nvim',
  gh 'mfussenegger/nvim-lint',
  gh 'mrcjkb/rustaceanvim',
  gh 'folke/lazydev.nvim',
  gh 'justinsgithub/wezterm-types',

  -- Git
  gh 'sindrets/diffview.nvim',
  gh 'NeogitOrg/neogit',

  -- Debugging
  'https://codeberg.org/mfussenegger/nvim-dap',
  gh 'rcarriga/nvim-dap-ui',
  gh 'theHamsta/nvim-dap-virtual-text',
  gh 'leoluz/nvim-dap-go',

  -- Testing
  gh 'vim-test/vim-test',
  gh 'nvim-neotest/neotest',
  gh 'Issafalcon/neotest-dotnet',
  gh 'arso/neotest-zig',
  gh 'rcasia/neotest-java',
  gh 'nvim-neotest/neotest-vim-test',
}

-- Built-in optional plugins
vim.cmd.packadd 'nvim.undotree'

--#region Management commands
vim.api.nvim_create_user_command('PackUpdate', function(args)
  -- Opens a confirmation buffer; `:write` applies, `:quit` cancels.
  vim.pack.update(#args.fargs > 0 and args.fargs or nil)
end, {
  nargs = '*',
  desc = 'Update plugins (all, or the given names)',
  complete = function()
    return vim.tbl_map(function(p)
      return p.spec.name
    end, vim.pack.get())
  end,
})

vim.api.nvim_create_user_command('PackClean', function()
  local unused = vim
    .iter(vim.pack.get())
    :filter(function(p)
      return not p.active
    end)
    :map(function(p)
      return p.spec.name
    end)
    :totable()

  if #unused == 0 then
    vim.notify('vim.pack: nothing to clean', vim.log.levels.INFO)
    return
  end

  local choice = vim.fn.confirm('Delete unused plugins?\n' .. table.concat(unused, '\n'), '&Yes\n&No', 2)
  if choice == 1 then
    vim.pack.del(unused)
  end
end, { desc = 'Delete installed plugins that are no longer in lua/pack.lua' })
--#endregion
