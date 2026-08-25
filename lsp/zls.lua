return {
  cmd = { 'zls' },
  filetypes = { 'zig', 'zir' },
  root_markers = { 'zls.json', 'build.zig', '.git' },
  workspace_required = false,
  settings = {
    zls = {
      enable_build_on_save = true,
      build_on_save_step = 'check',
    },
  },
}
