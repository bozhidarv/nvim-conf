-- Plugin integrations. Only plugins that are installed (lua/pack.lua) are covered;
-- groups that plugins already link to sensible builtins are left alone.

local blend = require('tomorrow-night.palette').blend

---@param c TomorrowNight.Palette
---@param config TomorrowNight.Config
return function(c, config)
  local bg = config.transparent and 'NONE' or c.bg
  local bg_dark = config.transparent and 'NONE' or c.bg_dark

  local hl = {}
  local function add(groups)
    for k, v in pairs(groups) do
      hl[k] = v
    end
  end

  --#region mini.nvim
  add {
    MiniIconsAzure = { fg = c.blue },
    MiniIconsBlue = { fg = c.blue },
    MiniIconsCyan = { fg = c.aqua },
    MiniIconsGreen = { fg = c.green },
    MiniIconsGrey = { fg = c.comment },
    MiniIconsOrange = { fg = c.orange },
    MiniIconsPurple = { fg = c.purple },
    MiniIconsRed = { fg = c.red },
    MiniIconsYellow = { fg = c.yellow },

    MiniStatuslineModeNormal = { fg = c.bg, bg = c.blue, bold = true },
    MiniStatuslineModeInsert = { fg = c.bg, bg = c.green, bold = true },
    MiniStatuslineModeVisual = { fg = c.bg, bg = c.purple, bold = true },
    MiniStatuslineModeReplace = { fg = c.bg, bg = c.red, bold = true },
    MiniStatuslineModeCommand = { fg = c.bg, bg = c.yellow, bold = true },
    MiniStatuslineModeOther = { fg = c.bg, bg = c.aqua, bold = true },
    MiniStatuslineDevinfo = { fg = c.fg, bg = c.selection },
    MiniStatuslineFilename = { fg = c.fg, bg = c.line },
    MiniStatuslineFileinfo = { fg = c.comment, bg = c.line },
    MiniStatuslineInactive = { fg = c.comment, bg = c.bg },

    MiniDiffSignAdd = { fg = c.green },
    MiniDiffSignChange = { fg = c.yellow },
    MiniDiffSignDelete = { fg = c.red },
    MiniDiffOverAdd = { link = 'DiffAdd' },
    MiniDiffOverChange = { link = 'DiffText' },
    MiniDiffOverChangeBuf = { link = 'DiffTextAdd' },
    MiniDiffOverContext = { link = 'DiffChange' },
    MiniDiffOverContextBuf = {},
    MiniDiffOverDelete = { link = 'DiffDelete' },

    MiniClueBorder = { link = 'FloatBorder' },
    MiniClueDescGroup = { fg = c.blue },
    MiniClueDescSingle = { fg = c.fg },
    MiniClueNextKey = { fg = c.purple, bold = true },
    MiniClueNextKeyWithPostkeys = { fg = c.red, bold = true },
    MiniClueSeparator = { fg = c.comment },
    MiniClueTitle = { link = 'FloatTitle' },

    MiniIndentscopeSymbol = { fg = c.comment },
    MiniIndentscopeSymbolOff = { fg = c.red },

    MiniHipatternsFixme = { fg = c.bg, bg = c.red, bold = true },
    MiniHipatternsHack = { fg = c.bg, bg = c.yellow, bold = true },
    MiniHipatternsTodo = { fg = c.bg, bg = c.blue, bold = true },
    MiniHipatternsNote = { fg = c.bg, bg = c.aqua, bold = true },
  }
  --#endregion

  --#region fzf-lua (darker, borderless panels)
  add {
    FzfLuaNormal = { fg = c.fg, bg = bg_dark },
    FzfLuaBorder = { fg = c.border, bg = bg_dark },
    FzfLuaTitle = { fg = c.purple, bg = bg_dark, bold = true },
    FzfLuaBackdrop = { bg = '#000000' },
    FzfLuaPreviewNormal = { fg = c.fg, bg = bg },
    FzfLuaPreviewBorder = { fg = c.border, bg = bg },
    FzfLuaPreviewTitle = { fg = c.purple, bg = bg, bold = true },
    FzfLuaCursor = { fg = c.bg, bg = c.fg },
    FzfLuaCursorLine = { bg = c.selection },
    FzfLuaCursorLineNr = { fg = c.yellow, bold = true },
    FzfLuaSearch = { fg = c.bg, bg = c.yellow },
    FzfLuaScrollBorderEmpty = { fg = c.bg_dark },
    FzfLuaScrollBorderFull = { fg = c.selection },
    FzfLuaScrollFloatEmpty = { bg = c.bg_dark },
    FzfLuaScrollFloatFull = { bg = c.selection },
    FzfLuaHelpNormal = { fg = c.fg, bg = bg_dark },
    FzfLuaHelpBorder = { fg = c.border, bg = bg_dark },
    FzfLuaHeaderBind = { fg = c.yellow },
    FzfLuaHeaderText = { fg = c.orange },
    FzfLuaPathColNr = { fg = c.comment },
    FzfLuaPathLineNr = { fg = c.green },
    FzfLuaBufName = { fg = c.purple },
    FzfLuaBufNr = { fg = c.yellow },
    FzfLuaBufFlagCur = { fg = c.orange },
    FzfLuaBufFlagAlt = { fg = c.blue },
    FzfLuaTabTitle = { fg = c.aqua, bold = true },
    FzfLuaTabMarker = { fg = c.yellow, bold = true },
    FzfLuaLiveSym = { fg = c.orange },
    FzfLuaDirPart = { fg = c.comment },
    FzfLuaFilePart = { fg = c.fg },
    FzfLuaFzfNormal = { fg = c.fg },
    FzfLuaFzfCursorLine = { bg = c.selection },
    FzfLuaFzfMatch = { fg = c.orange, bold = true },
    FzfLuaFzfBorder = { fg = c.border },
    FzfLuaFzfScrollbar = { fg = c.selection },
    FzfLuaFzfSeparator = { fg = c.selection },
    FzfLuaFzfGutter = { bg = bg_dark },
    FzfLuaFzfHeader = { fg = c.comment },
    FzfLuaFzfInfo = { fg = c.blue },
    FzfLuaFzfPointer = { fg = c.purple },
    FzfLuaFzfMarker = { fg = c.yellow },
    FzfLuaFzfSpinner = { fg = c.purple },
    FzfLuaFzfPrompt = { fg = c.blue },
    FzfLuaFzfQuery = { fg = c.fg },
  }
  --#endregion

  --#region oil.nvim
  add {
    OilDir = { fg = c.blue, bold = true },
    OilDirIcon = { fg = c.blue },
    OilLink = { fg = c.aqua },
    OilLinkTarget = { fg = c.comment, italic = true },
    OilOrphanLink = { fg = c.red },
    OilSocket = { fg = c.purple },
    OilCreate = { fg = c.green, bold = true },
    OilDelete = { fg = c.red, bold = true },
    OilMove = { fg = c.yellow, bold = true },
    OilCopy = { fg = c.aqua, bold = true },
    OilChange = { fg = c.orange, bold = true },
    OilRestore = { fg = c.green },
    OilPurge = { fg = c.red },
    OilTrash = { fg = c.red },
    OilTrashSourcePath = { fg = c.comment },
  }
  --#endregion

  --#region neogit
  add {
    NeogitBranch = { fg = c.blue, bold = true },
    NeogitBranchHead = { fg = c.blue, bold = true, underline = true },
    NeogitRemote = { fg = c.green, bold = true },
    NeogitObjectId = { fg = c.comment },
    NeogitStash = { fg = c.comment },
    NeogitFilePath = { fg = c.blue, italic = true },
    NeogitSectionHeader = { fg = c.purple, bold = true },
    NeogitSectionHeaderCount = { fg = c.orange },
    NeogitHunkHeader = { fg = c.fg, bg = c.selection, bold = true },
    NeogitHunkHeaderHighlight = { fg = c.bg, bg = c.blue, bold = true },
    NeogitHunkHeaderCursor = { fg = c.bg, bg = c.blue, bold = true },
    NeogitHunkMergeHeader = { fg = c.bg, bg = c.purple, bold = true },
    NeogitHunkMergeHeaderHighlight = { fg = c.bg, bg = c.purple, bold = true },
    NeogitDiffContext = { bg = bg },
    NeogitDiffContextHighlight = { bg = c.line },
    NeogitDiffContextCursor = { bg = c.line },
    NeogitDiffAdd = { fg = c.green, bg = blend(c.green, c.bg, 0.12) },
    NeogitDiffAddHighlight = { fg = c.green, bg = blend(c.green, c.bg, 0.18) },
    NeogitDiffAddCursor = { fg = c.green, bg = blend(c.green, c.bg, 0.25) },
    NeogitDiffAddInline = { fg = c.bg, bg = c.green },
    NeogitDiffDelete = { fg = c.red, bg = blend(c.red, c.bg, 0.12) },
    NeogitDiffDeleteHighlight = { fg = c.red, bg = blend(c.red, c.bg, 0.18) },
    NeogitDiffDeleteCursor = { fg = c.red, bg = blend(c.red, c.bg, 0.25) },
    NeogitDiffDeleteInline = { fg = c.bg, bg = c.red },
    NeogitDiffHeader = { fg = c.blue, bg = c.line, bold = true },
    NeogitDiffHeaderHighlight = { fg = c.orange, bg = c.line, bold = true },
    NeogitChangeModified = { fg = c.yellow, bold = true },
    NeogitChangeAdded = { fg = c.green, bold = true },
    NeogitChangeDeleted = { fg = c.red, bold = true },
    NeogitChangeRenamed = { fg = c.purple, bold = true },
    NeogitChangeUpdated = { fg = c.orange, bold = true },
    NeogitChangeCopied = { fg = c.aqua, bold = true },
    NeogitChangeNewFile = { fg = c.green, bold = true },
    NeogitChangeUnmerged = { fg = c.yellow, bold = true },
    NeogitPopupSectionTitle = { fg = c.purple, bold = true },
    NeogitPopupActionKey = { fg = c.blue, bold = true },
    NeogitPopupOptionKey = { fg = c.blue, bold = true },
    NeogitPopupSwitchKey = { fg = c.blue, bold = true },
    NeogitPopupConfigKey = { fg = c.blue, bold = true },
    NeogitPopupSwitchEnabled = { fg = c.green, bold = true },
    NeogitPopupOptionEnabled = { fg = c.green, bold = true },
    NeogitPopupConfigEnabled = { fg = c.green, bold = true },
    NeogitPopupBranchName = { fg = c.aqua, bold = true },
    NeogitGraphAuthor = { fg = c.orange },
    NeogitGraphRed = { fg = c.red },
    NeogitGraphOrange = { fg = c.orange },
    NeogitGraphYellow = { fg = c.yellow },
    NeogitGraphGreen = { fg = c.green },
    NeogitGraphCyan = { fg = c.aqua },
    NeogitGraphBlue = { fg = c.blue },
    NeogitGraphPurple = { fg = c.purple },
    NeogitGraphGray = { fg = c.comment },
    NeogitGraphWhite = { fg = c.fg },
    NeogitGraphBoldRed = { fg = c.red, bold = true },
    NeogitGraphBoldOrange = { fg = c.orange, bold = true },
    NeogitGraphBoldYellow = { fg = c.yellow, bold = true },
    NeogitGraphBoldGreen = { fg = c.green, bold = true },
    NeogitGraphBoldCyan = { fg = c.aqua, bold = true },
    NeogitGraphBoldBlue = { fg = c.blue, bold = true },
    NeogitGraphBoldPurple = { fg = c.purple, bold = true },
    NeogitGraphBoldGray = { fg = c.comment, bold = true },
    NeogitGraphBoldWhite = { fg = c.fg, bold = true },
    NeogitSignatureGood = { fg = c.green },
    NeogitSignatureBad = { fg = c.red, bold = true },
    NeogitSignatureMissing = { fg = c.purple },
    NeogitSignatureNone = { fg = c.comment },
    NeogitFloatHeader = { fg = c.fg, bg = c.line, bold = true },
    NeogitFloatHeaderHighlight = { fg = c.aqua, bg = c.line, bold = true },
  }
  --#endregion

  --#region diffview.nvim (diff buffers use the builtin Diff* groups)
  add {
    DiffviewFilePanelTitle = { fg = c.purple, bold = true },
    DiffviewFilePanelCounter = { fg = c.orange, bold = true },
    DiffviewFilePanelFileName = { fg = c.fg },
    DiffviewFilePanelPath = { fg = c.comment },
    DiffviewFilePanelRootPath = { fg = c.purple, bold = true },
    DiffviewFilePanelSelected = { fg = c.yellow },
    DiffviewFilePanelInsertions = { fg = c.green },
    DiffviewFilePanelDeletions = { fg = c.red },
    DiffviewFilePanelConflicts = { fg = c.orange, bold = true },
    DiffviewFolderName = { fg = c.blue, bold = true },
    DiffviewFolderSign = { fg = c.blue },
    DiffviewHash = { fg = c.orange },
    DiffviewReference = { fg = c.aqua },
    DiffviewStatusAdded = { fg = c.green },
    DiffviewStatusUntracked = { fg = c.green },
    DiffviewStatusModified = { fg = c.yellow },
    DiffviewStatusRenamed = { fg = c.purple },
    DiffviewStatusCopied = { fg = c.aqua },
    DiffviewStatusTypeChanged = { fg = c.orange },
    DiffviewStatusUnmerged = { fg = c.orange },
    DiffviewStatusUnknown = { fg = c.red },
    DiffviewStatusDeleted = { fg = c.red },
    DiffviewStatusBroken = { fg = c.red },
    DiffviewStatusIgnored = { fg = c.comment },
    DiffviewDiffAddAsDelete = { bg = blend(c.red, c.bg, 0.15) },
    DiffviewDiffDeleteDim = { fg = c.selection },
    DiffviewDim1 = { fg = c.comment },
    DiffviewSecondary = { fg = c.blue },
    DiffviewNonText = { link = 'NonText' },
  }
  --#endregion

  --#region snacks.nvim (input, terminal, image)
  add {
    SnacksInputNormal = { link = 'NormalFloat' },
    SnacksInputBorder = { fg = c.blue, bg = config.transparent and 'NONE' or c.line },
    SnacksInputTitle = { fg = c.blue, bg = config.transparent and 'NONE' or c.line, bold = true },
    SnacksInputIcon = { fg = c.blue },
    SnacksImageAnchor = { fg = c.aqua },
    SnacksImageLoading = { fg = c.comment },
    SnacksImageSpinner = { fg = c.purple },
  }
  --#endregion

  --#region nvim-treesitter-context
  add {
    TreesitterContext = { bg = c.line },
    TreesitterContextLineNumber = { fg = c.comment, bg = c.line },
    TreesitterContextBottom = { underline = true, sp = c.selection },
    TreesitterContextLineNumberBottom = { fg = c.comment, bg = c.line, underline = true, sp = c.selection },
    TreesitterContextSeparator = { fg = c.selection },
  }
  --#endregion

  --#region nvim-dap / nvim-dap-ui / nvim-dap-virtual-text
  add {
    DapBreakpoint = { fg = c.red },
    DapBreakpointCondition = { fg = c.yellow },
    DapBreakpointRejected = { fg = c.comment },
    DapLogPoint = { fg = c.aqua },
    DapStopped = { fg = c.green },
    DapStoppedLine = { bg = blend(c.green, c.bg, 0.15) },

    NvimDapVirtualText = { fg = c.comment, italic = true },
    NvimDapVirtualTextChanged = { fg = c.orange, italic = true },
    NvimDapVirtualTextError = { fg = c.red, italic = true },
    NvimDapVirtualTextInfo = { fg = c.blue, italic = true },

    DapUINormal = { link = 'Normal' },
    DapUIScope = { fg = c.aqua, bold = true },
    DapUIType = { fg = c.purple },
    DapUIValue = { fg = c.fg },
    DapUIVariable = { fg = c.fg },
    DapUIModifiedValue = { fg = c.orange, bold = true },
    DapUIDecoration = { fg = c.aqua },
    DapUIThread = { fg = c.green },
    DapUIStoppedThread = { fg = c.aqua },
    DapUIFrameName = { fg = c.fg },
    DapUICurrentFrameName = { fg = c.green, bold = true },
    DapUISource = { fg = c.purple },
    DapUILineNumber = { fg = c.aqua },
    DapUIFloatBorder = { link = 'FloatBorder' },
    DapUIWatchesEmpty = { fg = c.red },
    DapUIWatchesValue = { fg = c.green },
    DapUIWatchesError = { fg = c.red },
    DapUIBreakpointsPath = { fg = c.aqua },
    DapUIBreakpointsInfo = { fg = c.green },
    DapUIBreakpointsCurrentLine = { fg = c.green, bold = true },
    DapUIBreakpointsLine = { link = 'DapUILineNumber' },
    DapUIBreakpointsDisabledLine = { fg = c.comment },
    DapUIWinSelect = { fg = c.aqua, bold = true },
    DapUIEndOfBuffer = { link = 'EndOfBuffer' },
    DapUIStop = { fg = c.red },
    DapUIStopNC = { fg = c.red },
    DapUIPlayPause = { fg = c.green },
    DapUIPlayPauseNC = { fg = c.green },
    DapUIRestart = { fg = c.green },
    DapUIRestartNC = { fg = c.green },
    DapUIUnavailable = { fg = c.comment },
    DapUIUnavailableNC = { fg = c.comment },
    DapUIStepOver = { fg = c.blue },
    DapUIStepOverNC = { fg = c.blue },
    DapUIStepInto = { fg = c.blue },
    DapUIStepIntoNC = { fg = c.blue },
    DapUIStepBack = { fg = c.blue },
    DapUIStepBackNC = { fg = c.blue },
    DapUIStepOut = { fg = c.blue },
    DapUIStepOutNC = { fg = c.blue },
  }
  --#endregion

  --#region neotest
  add {
    NeotestPassed = { fg = c.green },
    NeotestFailed = { fg = c.red },
    NeotestRunning = { fg = c.yellow },
    NeotestSkipped = { fg = c.blue },
    NeotestUnknown = { fg = c.comment },
    NeotestWatching = { fg = c.orange },
    NeotestTest = { fg = c.fg },
    NeotestNamespace = { fg = c.purple },
    NeotestFocused = { bold = true, underline = true },
    NeotestFile = { fg = c.aqua },
    NeotestDir = { fg = c.blue },
    NeotestAdapterName = { fg = c.red, bold = true },
    NeotestIndent = { fg = c.selection },
    NeotestExpandMarker = { fg = c.selection },
    NeotestBorder = { fg = c.selection },
    NeotestWinSelect = { fg = c.aqua, bold = true },
    NeotestMarked = { fg = c.orange, bold = true },
    NeotestTarget = { fg = c.red },
  }
  --#endregion

  --#region arrow.nvim
  add {
    ArrowFileIndex = { fg = c.yellow, bold = true },
    ArrowCurrentFile = { fg = c.green, bold = true },
    ArrowAction = { fg = c.purple },
    ArrowDeleteMode = { fg = c.red, bold = true },
    ArrowBookmarkSign = { fg = c.yellow },
    -- Used by lua/plugins/statusline.lua
    ArrowStatusLine = { fg = c.yellow, bg = c.selection, bold = true },
  }
  --#endregion

  --#region quicker.nvim
  add {
    QuickFixHeaderHard = { fg = c.selection },
    QuickFixHeaderSoft = { fg = c.line },
    QuickFixFilename = { fg = c.blue },
    QuickFixLineNr = { fg = c.comment },
  }
  --#endregion

  --#region mason.nvim
  add {
    MasonHeader = { fg = c.bg, bg = c.purple, bold = true },
    MasonHeaderSecondary = { fg = c.bg, bg = c.blue, bold = true },
    MasonHighlight = { fg = c.blue },
    MasonHighlightBlock = { fg = c.bg, bg = c.blue },
    MasonHighlightBlockBold = { fg = c.bg, bg = c.blue, bold = true },
    MasonHighlightSecondary = { fg = c.purple },
    MasonHighlightBlockSecondary = { fg = c.bg, bg = c.purple },
    MasonHighlightBlockBoldSecondary = { fg = c.bg, bg = c.purple, bold = true },
    MasonMuted = { fg = c.comment },
    MasonMutedBlock = { fg = c.fg, bg = c.selection },
    MasonMutedBlockBold = { fg = c.fg, bg = c.selection, bold = true },
    MasonError = { fg = c.red },
    MasonWarning = { fg = c.yellow },
    MasonHeading = { bold = true },
  }
  --#endregion

  --#region Config modules (lua/custom)
  add {
    GitBlameInline = { fg = c.comment, italic = true },
  }
  --#endregion

  return hl
end
