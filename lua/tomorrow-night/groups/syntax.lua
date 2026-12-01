-- Legacy syntax groups (`:h group-name`) — also the fallback for treesitter

---@param c TomorrowNight.Palette
---@param config TomorrowNight.Config
return function(c, config)
  return {
    Comment = { fg = c.comment, italic = config.italic_comments },
    SpecialComment = { link = 'Comment' },
    Todo = { fg = c.yellow, bg = c.line, bold = true },

    Constant = { fg = c.orange },
    String = { fg = c.green },
    Character = { fg = c.green },
    Number = { fg = c.orange },
    Boolean = { fg = c.orange },
    Float = { fg = c.orange },

    Identifier = { fg = c.red },
    Function = { fg = c.blue },

    Statement = { fg = c.purple },
    Conditional = { fg = c.purple },
    Repeat = { fg = c.purple },
    Label = { fg = c.purple },
    Operator = { fg = c.fg },
    Keyword = { fg = c.purple },
    Exception = { fg = c.purple },

    PreProc = { fg = c.yellow },
    Include = { fg = c.blue },
    Define = { fg = c.purple },
    Macro = { fg = c.red },
    PreCondit = { fg = c.yellow },

    Type = { fg = c.yellow },
    StorageClass = { fg = c.yellow },
    Structure = { fg = c.yellow },
    Typedef = { fg = c.yellow },

    Special = { fg = c.aqua },
    SpecialChar = { fg = c.aqua },
    Tag = { fg = c.red },
    Delimiter = { fg = c.fg },
    Debug = { fg = c.red },

    Underlined = { underline = true },
    Bold = { bold = true },
    Italic = { italic = true },
    Ignore = { fg = c.selection },
    Error = { fg = c.red },

    -- Filetype-specific legacy groups still used by some plugins
    diffAdded = { link = 'Added' },
    diffChanged = { link = 'Changed' },
    diffRemoved = { link = 'Removed' },
    diffFile = { fg = c.blue, bold = true },
    diffLine = { fg = c.purple },
    diffIndexLine = { fg = c.comment },
    gitcommitSummary = { fg = c.fg, bold = true },
    gitcommitOverflow = { fg = c.red },
    markdownCode = { fg = c.aqua },
    markdownCodeBlock = { fg = c.aqua },
  }
end
