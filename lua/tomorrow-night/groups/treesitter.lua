-- Treesitter captures (`:h treesitter-highlight-groups`)

---@param c TomorrowNight.Palette
---@param config TomorrowNight.Config
return function(c, config)
  local hl = {
    -- Identifiers
    ['@variable'] = { fg = c.fg },
    ['@variable.builtin'] = { fg = c.red },
    ['@variable.parameter'] = { fg = c.red },
    ['@variable.parameter.builtin'] = { fg = c.red, italic = true },
    ['@variable.member'] = { fg = c.red },
    ['@property'] = { fg = c.red },
    ['@constant'] = { fg = c.orange },
    ['@constant.builtin'] = { fg = c.orange },
    ['@constant.macro'] = { fg = c.orange },
    ['@module'] = { fg = c.yellow },
    ['@module.builtin'] = { fg = c.yellow },
    ['@label'] = { fg = c.purple },

    -- Literals
    ['@string'] = { fg = c.green },
    ['@string.documentation'] = { fg = c.green },
    ['@string.regexp'] = { fg = c.aqua },
    ['@string.escape'] = { fg = c.aqua },
    ['@string.special'] = { fg = c.aqua },
    ['@string.special.symbol'] = { fg = c.green },
    ['@string.special.path'] = { fg = c.aqua },
    ['@string.special.url'] = { fg = c.aqua, underline = true },
    ['@character'] = { fg = c.green },
    ['@character.special'] = { fg = c.aqua },
    ['@boolean'] = { fg = c.orange },
    ['@number'] = { fg = c.orange },
    ['@number.float'] = { fg = c.orange },

    -- Types
    ['@type'] = { fg = c.yellow },
    ['@type.builtin'] = { fg = c.yellow },
    ['@type.definition'] = { fg = c.yellow },
    ['@attribute'] = { fg = c.yellow },
    ['@attribute.builtin'] = { fg = c.yellow },

    -- Functions
    ['@function'] = { fg = c.blue },
    ['@function.builtin'] = { fg = c.blue },
    ['@function.call'] = { fg = c.blue },
    ['@function.macro'] = { fg = c.blue },
    ['@function.method'] = { fg = c.blue },
    ['@function.method.call'] = { fg = c.blue },
    ['@constructor'] = { fg = c.yellow },
    ['@operator'] = { fg = c.fg },

    -- Keywords
    ['@keyword'] = { fg = c.purple },
    ['@keyword.coroutine'] = { fg = c.purple },
    ['@keyword.function'] = { fg = c.purple },
    ['@keyword.operator'] = { fg = c.purple },
    ['@keyword.import'] = { fg = c.blue },
    ['@keyword.type'] = { fg = c.purple },
    ['@keyword.modifier'] = { fg = c.purple },
    ['@keyword.repeat'] = { fg = c.purple },
    ['@keyword.return'] = { fg = c.purple },
    ['@keyword.debug'] = { fg = c.red },
    ['@keyword.exception'] = { fg = c.purple },
    ['@keyword.conditional'] = { fg = c.purple },
    ['@keyword.conditional.ternary'] = { fg = c.fg },
    ['@keyword.directive'] = { fg = c.yellow },
    ['@keyword.directive.define'] = { fg = c.purple },

    -- Punctuation
    ['@punctuation.delimiter'] = { fg = c.fg },
    ['@punctuation.bracket'] = { fg = c.fg },
    ['@punctuation.special'] = { fg = c.aqua },

    -- Comments
    ['@comment'] = { link = 'Comment' },
    ['@comment.documentation'] = { link = 'Comment' },
    ['@comment.error'] = { fg = c.bg, bg = c.red, bold = true },
    ['@comment.warning'] = { fg = c.bg, bg = c.yellow, bold = true },
    ['@comment.todo'] = { fg = c.bg, bg = c.blue, bold = true },
    ['@comment.note'] = { fg = c.bg, bg = c.aqua, bold = true },

    -- Markup (markdown, help, etc.)
    ['@markup.strong'] = { bold = true },
    ['@markup.italic'] = { italic = true },
    ['@markup.strikethrough'] = { strikethrough = true },
    ['@markup.underline'] = { underline = true },
    ['@markup.heading'] = { fg = c.blue, bold = true },
    ['@markup.quote'] = { fg = c.comment, italic = true },
    ['@markup.math'] = { fg = c.aqua },
    ['@markup.link'] = { fg = c.aqua },
    ['@markup.link.label'] = { fg = c.blue },
    ['@markup.link.url'] = { fg = c.aqua, underline = true },
    ['@markup.raw'] = { fg = c.aqua },
    ['@markup.raw.block'] = { fg = c.fg },
    ['@markup.list'] = { fg = c.red },
    ['@markup.list.checked'] = { fg = c.green },
    ['@markup.list.unchecked'] = { fg = c.comment },

    ['@diff.plus'] = { link = 'Added' },
    ['@diff.minus'] = { link = 'Removed' },
    ['@diff.delta'] = { link = 'Changed' },

    ['@tag'] = { fg = c.red },
    ['@tag.builtin'] = { fg = c.red },
    ['@tag.attribute'] = { fg = c.yellow },
    ['@tag.delimiter'] = { fg = c.fg },

    ['@none'] = {},
  }

  -- Distinct heading levels. The `.markdown` variants are what markview.nvim
  -- reads to color its headings.
  local headings = { c.red, c.orange, c.yellow, c.green, c.blue, c.purple }
  for level, color in ipairs(headings) do
    hl['@markup.heading.' .. level] = { fg = color, bold = true }
    hl['@markup.heading.' .. level .. '.markdown'] = { fg = color, bold = true }
  end

  return hl
end
