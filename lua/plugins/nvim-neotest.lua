---@diagnostic disable: missing-fields
local add = MiniDeps.add

add {
  source = 'nvim-neotest/neotest',
  depends = {
    'nvim-neotest/nvim-nio',
    'nvim-lua/plenary.nvim',
    'antoinemadec/FixCursorHold.nvim',
    'nvim-treesitter/nvim-treesitter',
    'Issafalcon/neotest-dotnet',
    -- 'lawrence-laz/neotest-zig',
    'StephanMoeller/neotest-zig',
    'mrcjkb/rustaceanvim',
  },
}

add {
  source = 'rcasia/neotest-java',
  depends = {
    'mfussenegger/nvim-jdtls',
    'mfussenegger/nvim-dap', -- for the debugger
    'rcarriga/nvim-dap-ui', -- recommended
    'theHamsta/nvim-dap-virtual-text', -- recommended
  },
}

add {
  source = 'nvim-neotest/neotest-vim-test',
  depends = {
    'vim-test/vim-test',
  },
}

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
