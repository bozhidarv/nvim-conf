require('lazydev').setup {
  library = {
    -- See the configuration section for more details
    -- Load luvit types when the `vim.uv` word is found
    { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
    { path = 'wezterm-types', mods = { 'wezterm' } },
    -- mini.nvim modules export globals (MiniIcons, MiniStatusline, ...): load its
    -- types whenever one is mentioned, not only on `require('mini.*')`
    { path = 'mini.nvim', words = { 'Mini%u' } },
  },
}
