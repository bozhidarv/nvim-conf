-- Editor UI (`:h highlight-groups`)

local blend = require('tomorrow-night.palette').blend

---@param c TomorrowNight.Palette
---@param config TomorrowNight.Config
return function(c, config)
  local bg = config.transparent and 'NONE' or c.bg
  local float_bg = config.transparent and 'NONE' or c.line

  return {
    Normal = { fg = c.fg, bg = bg },
    NormalNC = { fg = c.fg, bg = bg },
    NormalFloat = { fg = c.fg, bg = float_bg },
    FloatBorder = { fg = c.selection, bg = float_bg },
    FloatTitle = { fg = c.purple, bg = float_bg, bold = true },
    FloatFooter = { fg = c.comment, bg = float_bg },
    FloatShadow = { bg = '#000000', blend = 80 },
    FloatShadowThrough = { bg = '#000000', blend = 100 },

    Cursor = { fg = c.bg, bg = c.fg },
    lCursor = { link = 'Cursor' },
    CursorIM = { link = 'Cursor' },
    TermCursor = { reverse = true },
    CursorLine = { bg = c.line },
    CursorColumn = { bg = c.line },
    ColorColumn = { bg = c.line },
    CursorLineNr = { fg = c.yellow, bg = c.line },
    CursorLineSign = { bg = c.line },
    CursorLineFold = { fg = c.comment, bg = c.line },
    LineNr = { fg = c.comment },
    LineNrAbove = { link = 'LineNr' },
    LineNrBelow = { link = 'LineNr' },
    SignColumn = { fg = c.comment, bg = bg },
    FoldColumn = { fg = c.comment, bg = bg },
    Folded = { fg = c.comment, bg = c.line },
    Conceal = { fg = c.comment },
    EndOfBuffer = { fg = c.bg },
    NonText = { fg = c.selection },
    Whitespace = { fg = c.selection },
    SpecialKey = { fg = c.selection },
    Directory = { fg = c.blue },
    Title = { fg = c.blue, bold = true },

    Visual = { bg = c.selection },
    VisualNOS = { bg = c.selection },
    Search = { fg = c.bg, bg = c.yellow },
    CurSearch = { fg = c.bg, bg = c.orange },
    IncSearch = { link = 'CurSearch' },
    Substitute = { fg = c.bg, bg = c.red },
    MatchParen = { fg = c.orange, bg = c.selection, bold = true },
    QuickFixLine = { bg = c.selection, bold = true },

    WinSeparator = { fg = c.selection },
    VertSplit = { link = 'WinSeparator' },
    WinBar = { fg = c.fg, bg = bg, bold = true },
    WinBarNC = { fg = c.comment, bg = bg },
    StatusLine = { fg = c.fg, bg = c.line },
    StatusLineNC = { fg = c.comment, bg = c.line },
    StatusLineTerm = { link = 'StatusLine' },
    StatusLineTermNC = { link = 'StatusLineNC' },
    TabLine = { fg = c.comment, bg = c.line },
    TabLineFill = { bg = c.line },
    TabLineSel = { fg = c.fg, bg = c.bg, bold = true },

    -- Popup menu (completion)
    Pmenu = { fg = c.fg, bg = c.line },
    PmenuSel = { bg = c.selection, bold = true },
    PmenuKind = { fg = c.purple, bg = c.line },
    PmenuKindSel = { fg = c.purple, bg = c.selection },
    PmenuExtra = { fg = c.comment, bg = c.line },
    PmenuExtraSel = { fg = c.comment, bg = c.selection },
    PmenuMatch = { fg = c.orange, bg = c.line, bold = true },
    PmenuMatchSel = { fg = c.orange, bg = c.selection, bold = true },
    PmenuSbar = { bg = c.line },
    PmenuThumb = { bg = c.selection },
    PmenuBorder = { fg = c.selection, bg = c.line },
    PmenuShadow = { link = 'FloatShadow' },
    PmenuShadowThrough = { link = 'FloatShadowThrough' },
    ComplMatchIns = { fg = c.comment },
    ComplHint = { fg = c.comment },
    ComplHintMore = { fg = c.comment },
    WildMenu = { link = 'PmenuSel' },

    -- Messages
    ErrorMsg = { fg = c.red },
    WarningMsg = { fg = c.yellow },
    MoreMsg = { fg = c.green },
    ModeMsg = { fg = c.green, bold = true },
    Question = { fg = c.green },
    OkMsg = { fg = c.green },
    StderrMsg = { link = 'ErrorMsg' },
    StdoutMsg = { fg = c.fg },
    MsgArea = { fg = c.fg },
    MsgSeparator = { fg = c.selection, bg = c.line },

    -- Spelling
    SpellBad = { sp = c.red, undercurl = true },
    SpellCap = { sp = c.blue, undercurl = true },
    SpellLocal = { sp = c.aqua, undercurl = true },
    SpellRare = { sp = c.purple, undercurl = true },

    -- Diff (tinted backgrounds so the text keeps its syntax colors)
    DiffAdd = { bg = blend(c.green, c.bg, 0.18) },
    DiffChange = { bg = blend(c.blue, c.bg, 0.12) },
    DiffDelete = { fg = blend(c.red, c.bg, 0.6), bg = blend(c.red, c.bg, 0.15) },
    DiffText = { bg = blend(c.blue, c.bg, 0.32) },
    DiffTextAdd = { bg = blend(c.green, c.bg, 0.35) },
    Added = { fg = c.green },
    Changed = { fg = c.yellow },
    Removed = { fg = c.red },

    -- Snippets (`vim.snippet`)
    SnippetTabstop = { bg = c.selection },
    SnippetTabstopActive = { bg = c.selection, underline = true, sp = c.aqua },

    -- Misc builtins
    healthError = { fg = c.red },
    healthSuccess = { fg = c.green },
    healthWarning = { fg = c.yellow },
    RedrawDebugNormal = { reverse = true },
  }
end
