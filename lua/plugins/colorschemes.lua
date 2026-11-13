return {
  {
    "kepano/flexoki-neovim",
    name = "flexoki",
    config = function()
      local c = require("flexoki.palette").palette()
      require("flexoki").setup({
        highlight_groups = {
          -- UI
          NormalFloat = { bg = c["bg-2"] },
          FloatBorder = { fg = c["ui-3"], bg = c["bg-2"] },
          FloatTitle = { fg = c["bl"], bold = true },
          Pmenu = { fg = c["tx-2"], bg = c["bg-2"] },
          PmenuSel = { fg = c["tx"], bg = c["ui"] },
          CursorLine = { bg = c["bg-2"] },

          -- Editor
          Search = { fg = c["tx"], bg = "#503D02" }, -- yellow-850
          IncSearch = { fg = c["tx"], bg = "#AD8301" }, -- yellow-600
          CurSearch = { fg = c["bg"], bg = c["ye"] },
          Yank = { link = "Search" },

          -- Diagnostics
          DiagnosticUnderlineError = { undercurl = true, sp = c["re"] },
          DiagnosticUnderlineWarn = { undercurl = true, sp = c["ye"] },
          DiagnosticUnderlineInfo = { underline = true, sp = c["cy"] },
          DiagnosticUnderlineHint = { underline = true, sp = c["bl"] },
          DiagnosticUnderlineOk = { underline = true, sp = c["gr"] },
          DiagnosticDeprecated = { strikethrough = true, sp = c["re"] },

          -- Icons
          MiniIconsWhite = { fg = c["tx"] },
          MiniIconsAzure = { fg = "#66A0C8" }, -- blue-300
          MiniIconsBlue = { fg = c["bl"] },
          MiniIconsCyan = { fg = c["cy"] },
          MiniIconsGreen = { fg = c["gr"] },
          MiniIconsGrey = { fg = c["tx-2"] },
          MiniIconsOrange = { fg = c["or"] },
          MiniIconsPurple = { fg = c["pu"] },
          MiniIconsRed = { fg = c["re"] },
          MiniIconsYellow = { fg = c["ye"] },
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

          -- NeoTree
          NeoTreeDirectoryName = { link = "NeoTreeFileName" },
          NeoTreeModified = { link = "NeoTreeFileName" },
          NeoTreeGitAdded = { fg = "#BEC97E" }, -- green-200
          NeoTreeGitUntracked = { link = "NeoTreeGitAdded" },
          NeoTreeGitModified = { fg = "#ECCB60" }, -- yellow-200
          NeoTreeGitDeleted = { fg = c["re"] }, -- red-400
          NeoTreeGitConflict = { fg = c["re"], bold = true },

          -- Telescope
          TelescopeNormal = { link = "NormalFloat" },
          TelescopeBorder = { link = "FloatBorder" },
          TelescopeTitle = { link = "FloatTitle" },
          TelescopeSelection = { bg = c["ui"] },
          TelescopeSelectionCaret = { fg = c["re"], bg = c["ui"] },
        },
      })
    end,
  },
}
