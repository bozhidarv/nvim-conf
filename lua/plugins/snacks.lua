require('snacks').setup {
  image = { enabled = true },

  -- Replaces bigfile.nvim: files over 1 MiB get filetype `bigfile`
  -- (no LSP / treesitter / matchparen)
  bigfile = { enabled = true, size = 1024 * 1024 },

  -- Replaces dressing.nvim for `vim.ui.input` (`vim.ui.select` goes through fzf-lua)
  input = { enabled = true },

  -- Replaces toggleterm.nvim
  terminal = { enabled = true },
  lazygit = { enabled = true },
}

local float_term = function()
  Snacks.terminal.toggle(nil, { win = { position = 'float' } })
end

vim.keymap.set({ 'n', 't' }, [[<C-\>]], float_term, { desc = 'Toggle floating terminal' })
