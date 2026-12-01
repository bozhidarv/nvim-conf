-- LSP and diagnostics (`:h lsp-highlight`, `:h diagnostic-highlights`)

local blend = require('tomorrow-night.palette').blend

---@param c TomorrowNight.Palette
---@param config TomorrowNight.Config
return function(c, config)
  local hl = {
    LspReferenceText = { bg = c.selection },
    LspReferenceRead = { bg = c.selection },
    LspReferenceWrite = { bg = c.selection, underline = true },
    LspReferenceTarget = { link = 'LspReferenceText' },
    LspInlayHint = { fg = c.comment, bg = blend(c.selection, c.bg, 0.5), italic = true },
    LspCodeLens = { fg = c.comment, italic = true },
    LspCodeLensSeparator = { fg = c.selection },
    LspSignatureActiveParameter = { fg = c.orange, bold = true, underline = true },

    -- Semantic tokens: let most fall back to treesitter, adjust the few that differ
    ['@lsp.type.namespace'] = { link = '@module' },
    ['@lsp.type.parameter'] = { link = '@variable.parameter' },
    ['@lsp.type.property'] = { link = '@property' },
    ['@lsp.type.enumMember'] = { link = '@constant' },
    ['@lsp.type.macro'] = { link = '@function.macro' },
    ['@lsp.type.interface'] = { fg = c.yellow, italic = true },
    ['@lsp.type.typeParameter'] = { fg = c.yellow, italic = true },
    ['@lsp.typemod.variable.defaultLibrary'] = { link = '@variable.builtin' },
    ['@lsp.typemod.function.defaultLibrary'] = { link = '@function.builtin' },
    ['@lsp.typemod.variable.readonly'] = { link = '@constant' },
    ['@lsp.mod.deprecated'] = { strikethrough = true },
    ['@lsp.type.unresolvedReference'] = { undercurl = true, sp = c.red },
  }

  local diagnostics = {
    Error = c.red,
    Warn = c.yellow,
    Info = c.blue,
    Hint = c.aqua,
    Ok = c.green,
  }
  for name, color in pairs(diagnostics) do
    hl['Diagnostic' .. name] = { fg = color }
    hl['DiagnosticVirtualText' .. name] = { fg = color, bg = blend(color, c.bg, 0.1) }
    hl['DiagnosticVirtualLines' .. name] = { fg = color }
    hl['DiagnosticUnderline' .. name] = { sp = color, undercurl = true }
    hl['DiagnosticFloating' .. name] = { fg = color }
    hl['DiagnosticSign' .. name] = { fg = color }
  end
  hl.DiagnosticUnnecessary = { fg = c.comment }
  hl.DiagnosticDeprecated = { sp = c.comment, strikethrough = true }

  if config.transparent then
    for name in pairs(diagnostics) do
      hl['DiagnosticVirtualText' .. name].bg = 'NONE'
    end
  end

  return hl
end
