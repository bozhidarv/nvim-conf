local custom_filename = function()
  return '%f%m%r'
end

local custom_location = function()
  return [[%2l:%-2v|%p%%]]
end

local custom_diagnostics = function(_)
  local severities = vim.diagnostic.severity

  local diagnostics = ''

  local currCount
  for level = 1, 4 do
    currCount = vim.tbl_count(vim.diagnostic.get(0, { severity = level }))
    if currCount > 0 then
      diagnostics = diagnostics .. MiniIcons.get('lsp', string.lower(severities[level])) .. currCount .. ' '
    end
  end

  if diagnostics == '' then
    return ''
  end
  return '| ' .. diagnostics .. '|'
end

local custom_arrow = function()
  local arrowStatusline = require 'arrow.statusline'
  if arrowStatusline.is_on_arrow_file() then
    return '%#ArrowStatusLine#' .. arrowStatusline.text_for_statusline_with_icons()
  end

  return ''
end

local custom_git = function()
  local current_branch = require('custom.branch_name').get_branch_name()

  if current_branch == nil then
    return ''
  end

  return ' ' .. current_branch
end
require('mini.statusline').setup()

---@diagnostic disable-next-line: duplicate-set-field
MiniStatusline.active = function()
  local mode, mode_hl = MiniStatusline.section_mode { trunc_width = 120 }
  local git = custom_git()
  -- local git = MiniStatusline.section_git { trunc_width = 75 }
  local diff = MiniStatusline.section_diff { trunc_width = 75 }
  -- local diagnostics = MiniStatusline.section_diagnostics { trunc_width = 75 }
  local diagnostics = custom_diagnostics()
  -- local lsp = MiniStatusline.section_lsp { trunc_width = 75 }
  local arrow = custom_arrow()
  -- local filename = MiniStatusline.section_filename { trunc_width = 140 }
  local filename = custom_filename()
  local fileinfo = MiniStatusline.section_fileinfo { trunc_width = 120 }
  -- local location = MiniStatusline.section_location { trunc_width = 75 }
  -- local search = MiniStatusline.section_searchcount { trunc_width = 75 }
  local location = custom_location()

  return MiniStatusline.combine_groups {
    { hl = mode_hl, strings = { mode } },
    { hl = 'MiniStatuslineDevinfo', strings = { git, diff, diagnostics, arrow } },
    '%<', -- Mark general truncate point
    { hl = 'MiniStatuslineFilename', strings = { filename } },
    '%=', -- End left alignment
    { hl = 'MiniStatuslineFileinfo', strings = { fileinfo } },
    { hl = mode_hl, strings = { location } },
  }
end

--#region Toggle between this statusline and Neovim 0.12's default (`<leader>us`)
-- The 0.12 default shows: file, flags, diagnostics, LSP progress
-- (`vim.ui.progress_status()`), 'busy' and terminal exit codes.
local M = {}

local custom_statusline = vim.go.statusline

function M.toggle()
  if vim.go.statusline == custom_statusline then
    vim.cmd 'set statusline&'
    vim.notify 'Statusline: Neovim default'
  else
    vim.go.statusline = custom_statusline
    vim.notify 'Statusline: custom (mini.statusline)'
  end
end

return M
--#endregion
