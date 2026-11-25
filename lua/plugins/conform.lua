require('conform').setup {
  -- Define your formatters
  formatters_by_ft = {
    lua = { 'stylua' },
    javascript = { 'eslint_d', lsp_format = 'fallback', stop_after_first = true },
    typescript = { 'eslint_d', lsp_format = 'fallback', stop_after_first = true },
    typescriptreact = { 'eslint_d', lsp_format = 'fallback', stop_after_first = true },
    go = { 'gofumpt', 'gofmt', 'goimports', 'golines' },
    sh = { 'shfmt' },
    bash = { 'shfmt' },
    zsh = { 'shfmt' },
    c = { 'clang_format' },
    cpp = { 'clang_format' },
    yaml = { 'prettierd' },
    markdown = { 'prettierd' },
    astro = { 'prettierd' },
    css = { 'prettierd' },
    cs = { 'csharpier' },
    rust = { 'rustfmt' },
  },
  -- Set default options
  default_format_opts = {
    lsp_format = 'fallback',
  },
  -- Format on save, toggled with `:ToggleFormatOnSave` (off by default)
  format_on_save = function()
    if not vim.g.format_on_save then
      return
    end
    return { timeout_ms = 500 }
  end,
  -- Customize formatters
  formatters = {
    shfmt = {
      prepend_args = { '-i', '2' },
    },
    clang_format = {
      command = vim.fn.stdpath 'data' .. '/mason/packages/clang-format/venv/bin/clang-format',

      args = '--style="{AlignAfterOpenBracket: false, ColumnLimit: 100, BreakTemplateDeclarations: Yes}"',
    },
    -- zigfmt = {
    --   command = 'zig',
    --   args = { 'fmt', '--stdin' },
    -- },
  },
}

vim.g.format_on_save = false
vim.api.nvim_create_user_command('ToggleFormatOnSave', function()
  vim.g.format_on_save = not vim.g.format_on_save
  print('Setting autoformatting to: ' .. tostring(vim.g.format_on_save))
end, {})
