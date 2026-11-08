return {
  {
    "kepano/flexoki-neovim",
    name = "flexoki",
    config = function()
      local c = require("flexoki.palette").palette()
      require("flexoki").setup({
        highlight_groups = {
          -- Diagnostics
          DiagnosticUnderlineError = { undercurl = true, sp = c["re"] },
          DiagnosticUnderlineWarn = { undercurl = true, sp = c["ye"] },
          DiagnosticUnderlineInfo = { underline = true, sp = c["cy"] },
          DiagnosticUnderlineHint = { underline = true, sp = c["bl"] },
          DiagnosticUnderlineOk = { underline = true, sp = c["gr"] },
          DiagnosticDeprecated = { strikethrough = true, sp = c["re"] },

          -- Completion kind icons
          BlinkCmpKindField = { fg = c["bl"] },
          BlinkCmpKindProperty = { fg = c["bl"] },
          BlinkCmpKindVariable = { fg = c["bl"] },
          BlinkCmpKindFunction = { fg = c["pu"] },
          BlinkCmpKindMethod = { fg = c["pu"] },
          BlinkCmpKindKeyword = { fg = c["ma"] },
          BlinkCmpKindClass = { fg = c["ye"] },
          BlinkCmpKindInterface = { fg = c["ye"] },
          BlinkCmpKindModule = { fg = c["ye"] },
          BlinkCmpKindUnit = { fg = c["gr"] },
          BlinkCmpKindValue = { fg = c["or"] },
          BlinkCmpKindEnum = { fg = c["ye"] },
          BlinkCmpKindSnippet = { fg = c["gr"] },
          BlinkCmpKindColor = { fg = c["re"] },
          BlinkCmpKindFile = { fg = c["ui-3"] },
          BlinkCmpKindReference = { fg = c["cy"] },
          BlinkCmpKindFolder = { fg = c["ye"] },
          BlinkCmpKindEnumMember = { fg = c["bl"] },
          BlinkCmpKindConstant = { fg = c["or"] },
          BlinkCmpKindStruct = { fg = c["ye"] },
          BlinkCmpKindEvent = { fg = c["ye"] },
          BlinkCmpKindOperator = { fg = c["cy"] },
          BlinkCmpKindTypeParameter = { fg = c["ye"] },

          Pmenu = { fg = c["tx-2"], bg = c["ui"] },
          CursorLine = { bg = c["bg-2"] },
        },
      })
    end,
  },
}
