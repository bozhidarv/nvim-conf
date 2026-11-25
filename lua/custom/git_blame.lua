-- Inline git blame for the cursor line (replaces inline_git_blame.nvim).
--
-- Shows `<author>, <time ago> • <summary>` as end-of-line virtual text after the
-- cursor rests on a line. Works with unsaved changes (`git blame --contents -`).
-- Hunk signs/overlay stay with mini.diff; this only adds authorship.

local M = {}

local api = vim.api

local config = {
  enabled = true,
  debounce_ms = 150,
  you_label = 'You', -- replaces your own name; false to disable
  excluded_filetypes = { 'help', 'oil', 'neogitstatus', 'fzf', 'snacks_terminal', 'undotree' },
  hl = 'GitBlameInline',
}

local ns = api.nvim_create_namespace 'custom-git-blame'
local timer = assert(vim.uv.new_timer())
---@type table<string, string|false> git user.email per directory
local email_cache = {}
local request_id = 0

local function clear(bufnr)
  if api.nvim_buf_is_valid(bufnr) then
    api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)
  end
end

local function time_ago(ts)
  local diff = os.time() - ts
  local units = {
    { 365 * 24 * 3600, 'year' },
    { 30 * 24 * 3600, 'month' },
    { 7 * 24 * 3600, 'week' },
    { 24 * 3600, 'day' },
    { 3600, 'hour' },
    { 60, 'minute' },
  }
  for _, u in ipairs(units) do
    local n = math.floor(diff / u[1])
    if n >= 1 then
      return ('%d %s%s ago'):format(n, u[2], n > 1 and 's' or '')
    end
  end
  return 'just now'
end

---@param dir string
---@return string|false
local function user_email(dir)
  if email_cache[dir] == nil then
    local out = vim.system({ 'git', 'config', 'user.email' }, { cwd = dir, text = true }):wait()
    email_cache[dir] = out.code == 0 and vim.trim(out.stdout) or false
  end
  return email_cache[dir]
end

---@param lines string[] `git blame --porcelain` output for a single line
local function parse(lines)
  local sha = (lines[1] or ''):match '^(%x+)'
  if not sha then
    return nil
  end
  local info = { sha = sha }
  for _, l in ipairs(lines) do
    local key, val = l:match '^(%S+) (.*)$'
    if key == 'author' then
      info.author = val
    elseif key == 'author-mail' then
      info.mail = val:gsub('[<>]', '')
    elseif key == 'author-time' then
      info.time = tonumber(val)
    elseif key == 'summary' then
      info.summary = val
    end
  end
  return info
end

local function show(bufnr)
  if not config.enabled or not api.nvim_buf_is_valid(bufnr) or api.nvim_get_current_buf() ~= bufnr then
    return
  end
  if vim.bo[bufnr].buftype ~= '' or vim.tbl_contains(config.excluded_filetypes, vim.bo[bufnr].filetype) then
    return
  end
  local file = api.nvim_buf_get_name(bufnr)
  if file == '' or not vim.uv.fs_stat(file) then
    return
  end

  local lnum = api.nvim_win_get_cursor(0)[1]
  local dir = vim.fs.dirname(file)
  local content = table.concat(api.nvim_buf_get_lines(bufnr, 0, -1, false), '\n') .. '\n'

  request_id = request_id + 1
  local id = request_id

  vim.system(
    { 'git', 'blame', '--porcelain', '-L', lnum .. ',' .. lnum, '--contents', '-', '--', file },
    { cwd = dir, text = true, stdin = content },
    vim.schedule_wrap(function(out)
      -- Drop stale results (cursor moved / newer request started)
      if id ~= request_id or out.code ~= 0 or not api.nvim_buf_is_valid(bufnr) then
        return
      end
      if api.nvim_get_current_buf() ~= bufnr or api.nvim_win_get_cursor(0)[1] ~= lnum then
        return
      end

      local info = parse(vim.split(out.stdout, '\n'))
      if not info then
        return
      end

      local text
      if info.sha:match '^0+$' then
        text = 'Not committed yet'
      else
        local author = info.author or '?'
        if config.you_label and info.mail and info.mail == user_email(dir) then
          author = config.you_label
        end
        text = ('%s, %s • %s'):format(author, info.time and time_ago(info.time) or '?', info.summary or '')
      end

      clear(bufnr)
      api.nvim_buf_set_extmark(bufnr, ns, lnum - 1, 0, {
        virt_text = { { '    ' .. text, config.hl } },
        virt_text_pos = 'eol',
        hl_mode = 'combine',
      })
    end)
  )
end

local function schedule_show()
  local bufnr = api.nvim_get_current_buf()
  clear(bufnr)
  request_id = request_id + 1 -- invalidate in-flight requests
  timer:stop()
  if not config.enabled then
    return
  end
  timer:start(config.debounce_ms, 0, function()
    vim.schedule(function()
      if api.nvim_get_mode().mode:sub(1, 1) == 'n' then
        show(bufnr)
      end
    end)
  end)
end

function M.toggle()
  config.enabled = not config.enabled
  if config.enabled then
    schedule_show()
  else
    clear(api.nvim_get_current_buf())
  end
  vim.notify('Inline git blame ' .. (config.enabled and 'enabled' or 'disabled'))
end

---@param opts? table overrides for the defaults at the top of this file
function M.setup(opts)
  config = vim.tbl_deep_extend('force', config, opts or {})
  api.nvim_set_hl(0, config.hl, { link = 'Comment', default = true })

  if vim.fn.executable 'git' == 0 then
    return
  end

  local group = api.nvim_create_augroup('custom-git-blame', { clear = true })
  api.nvim_create_autocmd({ 'CursorMoved', 'BufEnter', 'InsertLeave' }, { group = group, callback = schedule_show })
  api.nvim_create_autocmd({ 'InsertEnter', 'BufLeave' }, {
    group = group,
    callback = function(ev)
      timer:stop()
      request_id = request_id + 1
      clear(ev.buf)
    end,
  })
  api.nvim_create_autocmd('ColorScheme', {
    group = group,
    callback = function()
      api.nvim_set_hl(0, config.hl, { link = 'Comment', default = true })
    end,
  })
end

return M
