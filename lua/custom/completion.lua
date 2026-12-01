-- Native completion (replaces mini.completion + mini.snippets).
--
-- * Buffers WITHOUT an LSP: the built-in 'autocomplete' option pops up buffer
--   words as you type (configured in options.lua).
-- * Buffers WITH an LSP: `vim.lsp.completion` is triggered (debounced) on every
--   identifier character plus the server's trigger characters. 'autocomplete' is
--   turned off for those buffers so the two don't fight over the menu.
--   Snippets, auto-imports and item commands are applied on accept (<C-y>).
-- * The docs of the selected item show in the 'completeopt' "popup" window.
-- * Signature help pops up on the server's signature trigger characters.
--
-- Keys (insert mode):
--   <C-Space>  force LSP completion
--   <A-Space>  buffer-word completion (<C-n>)
--   <C-f>/<C-b> scroll the docs/signature window
--   <C-l>/<C-h> jump to next/previous snippet tabstop (<Tab>/<S-Tab> defaults removed)

local M = {}

local DEBOUNCE_MS = 100

local api = vim.api

---@param item lsp.CompletionItem
local function convert(item)
  local kind = vim.lsp.protocol.CompletionItemKind[item.kind] or 'Unknown'
  if not _G.MiniIcons then
    return {}
  end
  local icon, hl = MiniIcons.get('lsp', kind:lower())
  return { kind = icon .. ' ' .. kind, kind_hlgroup = hl }
end

local function in_insert_mode()
  return api.nvim_get_mode().mode:sub(1, 1) == 'i'
end

--#region Signature help
---@param bufnr integer
---@return string[]
local function signature_triggers(bufnr)
  local chars = {}
  for _, client in ipairs(vim.lsp.get_clients { bufnr = bufnr, method = 'textDocument/signatureHelp' }) do
    local provider = client.server_capabilities.signatureHelpProvider or {}
    vim.list_extend(chars, provider.triggerCharacters or {})
    vim.list_extend(chars, provider.retriggerCharacters or {})
  end
  return chars
end

local function close_signature(bufnr)
  local win = vim.b[bufnr].lsp_floating_preview
  if win and api.nvim_win_is_valid(win) then
    api.nvim_win_close(win, true)
  end
end

local function show_signature()
  vim.lsp.buf.signature_help {
    focusable = false,
    silent = true,
    close_events = { 'InsertLeave', 'BufLeave', 'CursorMoved' },
  }
end
--#endregion

---Enable LSP-driven auto completion and signature help for a buffer.
---@param client vim.lsp.Client
---@param bufnr integer
function M.attach(client, bufnr)
  if client:supports_method('textDocument/completion', bufnr) then
    vim.lsp.completion.enable(true, client.id, bufnr, { autotrigger = true, convert = convert })
    vim.bo[bufnr].autocomplete = false
  end

  -- Only one set of autocmds per buffer, no matter how many clients attach
  local group = api.nvim_create_augroup('custom-completion-' .. bufnr, { clear = true })
  local timer = assert(vim.uv.new_timer())

  api.nvim_create_autocmd('InsertCharPre', {
    group = group,
    buffer = bufnr,
    callback = function()
      local char = vim.v.char

      -- Signature help
      if char == ')' then
        vim.schedule(function()
          close_signature(bufnr)
        end)
      elseif vim.tbl_contains(signature_triggers(bufnr), char) then
        vim.schedule(show_signature)
      end

      -- Completion on identifier characters (server trigger characters are
      -- handled by `autotrigger`). While the menu is open Nvim filters it.
      if vim.fn.pumvisible() == 1 or not char:match '[%w_]' then
        return
      end
      timer:stop()
      timer:start(
        DEBOUNCE_MS,
        0,
        vim.schedule_wrap(function()
          if in_insert_mode() and vim.fn.pumvisible() == 0 and api.nvim_get_current_buf() == bufnr then
            vim.lsp.completion.get()
          end
        end)
      )
    end,
  })

  api.nvim_create_autocmd('BufWipeout', {
    group = group,
    buffer = bufnr,
    once = true,
    callback = function()
      timer:stop()
      timer:close()
    end,
  })

  vim.keymap.set('i', '<C-Space>', vim.lsp.completion.get, { buffer = bufnr, desc = 'LSP completion' })
end

--#region Global keymaps
---Scroll the completion docs (or signature help) window, else feed `key`.
local function scroll(key, lines)
  return function()
    local win = vim.fn.pumvisible() == 1 and vim.fn.complete_info({ 'preview_winid' }).preview_winid or nil
    if not (win and win > 0 and api.nvim_win_is_valid(win)) then
      win = vim.b.lsp_floating_preview
    end

    if win and api.nvim_win_is_valid(win) then
      api.nvim_win_call(win, function()
        local cmd = lines > 0 and '\5' or '\25' -- <C-e> / <C-y>
        vim.cmd('normal! ' .. math.abs(lines) .. cmd)
      end)
      return
    end

    api.nvim_feedkeys(vim.keycode(key), 'n', false)
  end
end

---Jump to the next/previous snippet tabstop if possible, otherwise run `fallback`.
---@param direction 1|-1
---@param fallback string|function Keys to feed, or a function to call
function M.snippet_jump_or(direction, fallback)
  return function()
    if vim.snippet.active { direction = direction } then
      vim.snippet.jump(direction)
    elseif type(fallback) == 'function' then
      fallback()
    else
      api.nvim_feedkeys(vim.keycode(fallback), 'n', false)
    end
  end
end

function M.setup()
  -- Snippet jumps on <C-l>/<C-h> instead of the default <Tab>/<S-Tab>
  for _, key in ipairs { '<Tab>', '<S-Tab>' } do
    pcall(vim.keymap.del, { 'i', 's' }, key)
  end
  vim.keymap.set({ 'i', 's' }, '<C-l>', M.snippet_jump_or(1, '<C-l>'), { desc = 'Next snippet tabstop' })
  vim.keymap.set({ 'i', 's' }, '<C-h>', M.snippet_jump_or(-1, '<C-h>'), { desc = 'Previous snippet tabstop' })

  vim.keymap.set('i', '<A-Space>', '<C-n>', { desc = 'Buffer word completion' })
  vim.keymap.set('i', '<C-f>', scroll('<C-f>', 4), { desc = 'Scroll docs down' })
  vim.keymap.set('i', '<C-b>', scroll('<C-b>', -4), { desc = 'Scroll docs up' })
end
--#endregion

return M
