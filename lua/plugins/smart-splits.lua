-- Seamless <C-hjkl> / <M-hjkl> across Neovim windows and tmux panes.
--
-- smart-splits v3 ships no multiplexer support itself; the tmux backend is a
-- separate plugin (smart-splits-nvim/backend-tmux). It marks the tmux pane with
-- `@pane-is-vim`, which the bindings in ~/.config/tmux/tmux.conf branch on.
-- Must not be lazy loaded, or tmux keeps swallowing <C-hjkl>.
--
-- Outside tmux the backend doesn't resolve and this is plain window movement.

require('smart-splits').setup {
  mux = {
    backend = 'smart-splits-backend-tmux',
    -- Don't nag when Neovim runs outside tmux
    warn_if_unusable = false,
  },
  -- Same as tmux's `select-pane` in tmux.conf: wrap to the far side
  move = { at_edge = 'wrap' },
  resize = { amount = 3 },
}
