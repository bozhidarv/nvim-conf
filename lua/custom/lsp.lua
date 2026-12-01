local severities = vim.diagnostic.severity

--- @type vim.diagnostic.Opts.Signs
local signs_config = { text = {}, numhl = {} }

for level = 1, 4 do
  local severity = string.lower(severities[level])
  local num_hl_name = 'DiagnosticSign' .. require('utils').firstToUpper(severity)

  table.insert(signs_config.numhl, num_hl_name)
  signs_config.text = vim.tbl_extend('force', signs_config.text, { [severities[level]] = MiniIcons.get('lsp', severity) })
end

vim.diagnostic.config {
  signs = signs_config,
  virtual_text = true,
}

local function updateJdtConfigs()
  local jdtls_dap = require 'jdtls.dap'
  local dap = require 'dap'
  jdtls_dap.setup_dap_main_class_configs {
    on_ready = function()
      ---@param configs dap.Configuration[]
      jdtls_dap.fetch_main_configs(nil, function(configs)
        for _, conf in pairs(configs) do
          ---@type dap.Configuration
          local new_dap_config = {
            cwd = conf.cwd,
            type = 'java',
            name = conf.name .. ' with custom args',
            projectName = conf.projectName,
            mainClass = conf.mainClass,
            modulePaths = conf.modulePaths,
            classPaths = conf.classPaths,
            javaExec = conf.javaExec,
            request = 'launch',
            console = 'integratedTerminal',
            vmArgs = conf.vmArgs,
            args = function()
              return vim.fn.input 'Args: '
            end,
          }

          local already_added = false
          for _, dap_conf in pairs(dap.configurations.java) do
            if dap_conf.name == new_dap_config.name then
              already_added = true
            end
          end
          if not already_added then
            table.insert(dap.configurations.java, new_dap_config)
          end
        end
      end)
    end,
  }
end

require('custom.completion').setup()

--#region LSP progress (replaces fidget.nvim)
-- Shown as native progress messages (see `:h progress-message`)
vim.api.nvim_create_autocmd('LspProgress', {
  group = vim.api.nvim_create_augroup('lsp-progress', { clear = true }),
  callback = function(ev)
    local value = ev.data.params.value
    if type(value) ~= 'table' or not value.kind then
      return
    end
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    vim.api.nvim_echo({ { value.message or (value.kind == 'end' and 'done' or '') } }, false, {
      id = 'lsp.' .. ev.data.client_id .. '.' .. tostring(ev.data.params.token),
      kind = 'progress',
      source = 'vim.lsp',
      title = (client and client.name .. ': ' or '') .. (value.title or ''),
      status = value.kind ~= 'end' and 'running' or 'success',
      percent = value.percentage,
    })
  end,
})
--#endregion

--#region LspAttach
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
  callback = function(event)
    local bufnr = event.buf

    ---@type vim.lsp.Client|nil
    local client = vim.lsp.get_client_by_id(event.data.client_id)

    if vim.fn.maparg('gra', 'n') ~= '' then
      vim.keymap.del('n', 'gra')
    end

    if vim.fn.maparg('grn', 'n') ~= '' then
      vim.keymap.del('n', 'grn')
    end

    vim.keymap.set('n', 'gd', require('fzf-lua').lsp_definitions, { buffer = bufnr, desc = '[G]oto [D]efinition' })
    vim.keymap.set('n', 'grr', require('fzf-lua').lsp_references, { buffer = bufnr, desc = '[G]oto [R]eferences' })
    -- vim.keymap.set('n', 'gr', require('fzf-lua').lsp_references, { buffer = bufnr, desc = '[G]oto [R]eferences' })
    vim.keymap.set('n', 'gri', require('fzf-lua').lsp_implementations, { buffer = bufnr, desc = '[G]oto [I]mplementation' })
    -- vim.keymap.set('n', 'gI', require('fzf-lua').lsp_implementations, { buffer = bufnr, desc = '[G]oto [I]mplementation' })
    vim.keymap.set('n', 'grt', require('fzf-lua').lsp_typedefs, { buffer = bufnr, desc = 'Type [D]efinition' })
    -- vim.keymap.set('n', '<leader>D', require('fzf-lua').lsp_typedefs, { buffer = bufnr, desc = 'Type [D]efinition' })
    vim.keymap.set('n', 'gO', require('fzf-lua').lsp_document_symbols, { buffer = bufnr, desc = '[D]ocument [S]ymbols' })
    -- vim.keymap.set('n', '<leader>cs', require('fzf-lua').lsp_document_symbols, { buffer = bufnr, desc = '[D]ocument [S]ymbols' })
    vim.keymap.set('n', 'go', require('fzf-lua').lsp_live_workspace_symbols, { buffer = bufnr, desc = '[W]orkspace [S]ymbols' })
    -- vim.keymap.set('n', '<leader>cS', require('fzf-lua').lsp_live_workspace_symbols, { buffer = bufnr, desc = '[W]orkspace [S]ymbols' })

    vim.keymap.set({ 'n', 'v' }, '<leader>ca', require('fzf-lua').lsp_code_actions, { buffer = bufnr, desc = '[C]ode [A]ctions' })
    vim.keymap.set({ 'n' }, '<leader>cr', vim.lsp.buf.rename, { buffer = bufnr, desc = '[C]ode [R]ename' })

    vim.keymap.set('n', '<leader>cf', function()
      require('conform').format { async = true }
    end, { buffer = bufnr, desc = 'Format buffer' })

    -- See `:help K` for why this keymap
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, { buffer = bufnr, desc = 'Hover Documentation' })
    vim.keymap.set('n', '<leader>ck', vim.lsp.buf.hover, { buffer = bufnr, desc = 'Hover Documentation' })

    vim.keymap.set('n', '<leader>ch', vim.lsp.buf.signature_help, { buffer = bufnr, desc = 'Signature Documentation' })
    vim.keymap.set(
      'i',
      '<C-h>',
      require('custom.completion').snippet_jump_or(-1, vim.lsp.buf.signature_help),
      { buffer = bufnr, desc = 'Previous snippet tabstop / Signature Documentation' }
    )

    -- Lesser used LSP functionality
    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, { buffer = bufnr, desc = '[G]oto [D]eclaration' })
    vim.keymap.set('n', '<leader>cwa', vim.lsp.buf.add_workspace_folder, { buffer = bufnr, desc = '[W]orkspace [A]dd Folder' })
    vim.keymap.set('n', '<leader>cwr', vim.lsp.buf.remove_workspace_folder, { buffer = bufnr, desc = '[W]orkspace [R]emove Folder' })
    vim.keymap.set('n', '<leader>cwl', function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, { buffer = bufnr, desc = '[W]orkspace [L]ist Folders' })

    -- Create a command `:Format` local to the LSP buffer
    vim.api.nvim_buf_create_user_command(bufnr, 'Format', function(_)
      vim.lsp.buf.format()
    end, { desc = 'Format current buffer with LSP' })

    if client and (client.name == 'jdtls') then
      vim.keymap.set('n', '<leader>cu', updateJdtConfigs, { silent = true, buffer = bufnr, desc = 'UpdateJdtDapConfigs' })
      vim.keymap.set('n', '<leader>tjc', function()
        require('jdtls').test_nearest_method()
      end, { silent = true, desc = 'Run closest test' })
      vim.keymap.set('n', '<leader>tjf', function()
        require('jdtls').test_class()
      end)
    end

    if client and (client.name == 'rust-analyzer') then
      vim.keymap.set(
        'n',
        'K', -- Override Neovim's built-in hover keymap with rustaceanvim's hover actions
        function()
          vim.cmd.RustLsp { 'hover', 'actions' }
        end,
        { silent = true, buffer = bufnr }
      )
    end

    if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
      local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
      vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = function()
          vim.lsp.buf.document_highlight()
        end,
      })

      vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = function()
          vim.lsp.buf.clear_references()
        end,
      })

      vim.api.nvim_create_autocmd('LspDetach', {
        group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
        callback = function(event2)
          vim.lsp.buf.clear_references()
          vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
        end,
      })
    end

    if client then
      require('custom.completion').attach(client, bufnr)
    end

    -- Prefer LSP folding if client supports it
    if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_foldingRange) then
      local win = vim.api.nvim_get_current_win()
      vim.wo[win][0].foldexpr = 'v:lua.vim.lsp.foldexpr()'
    end

    if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint) then
      vim.keymap.set('n', '<leader>cth', function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = bufnr })
      end, { buffer = bufnr, desc = '[T]oggle Inlay [H]ints' })
    end

    if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_codeLens) then
      vim.lsp.codelens.enable(true, { bufnr = bufnr })
      -- vim.api.nvim_create_autocmd({ 'BufEnter', 'CursorHold', 'InsertLeave' }, {
      --   group = vim.api.nvim_create_augroup('refresh-codelens', { clear = true }),
      --   callback = function(e) end,
      -- })
      vim.keymap.set('n', '<leader>cl', vim.lsp.codelens.run, { buffer = bufnr, desc = 'Run current line codelenses' })
      -- vim.api.nvim_create_autocmd({ 'BufLeave' }, {
      --   group = vim.api.nvim_create_augroup('clear-codelens', { clear = true }),
      --   callback = function(e) end,
      -- })
    end
  end,
})
--#endregion
