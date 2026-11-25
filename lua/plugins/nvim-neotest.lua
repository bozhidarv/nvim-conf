---@diagnostic disable: missing-fields
require('neotest').setup {
  log_level = vim.log.levels.TRACE,
  adapters = {
    -- require 'neotest-rust' {
    --   args = { '--no-capture' },
    --   dap_adapter = 'codelldb',
    -- },
    -- require 'neotest-vim-test' { allow_filetypes = { 'zig' } },
    require 'neotest-dotnet' {
      dap = { adapter_name = 'coreclr' },
    },
    require 'rustaceanvim.neotest',
    require 'neotest-zig' {
      dap = {
        adapter = 'codelldb',
      },
    },
    -- require 'neotest-java' {
    --   junit_jar = nil,
    --   incremental_build = true,
    -- },
  },
}
