return {
  {
    "kepano/flexoki-neovim",
    name = "flexoki",
    config = function()
      local c = require("flexoki.palette").palette()
      require("flexoki").setup({
        highlight_groups = {
          -- === UI ===
          WinSeparator = { bg = c["bg"], fg = c["ui"] },
          NormalFloat = { bg = c["bg-2"] },
          FloatBorder = { fg = c["ui-3"], bg = c["bg-2"] },
          FloatTitle = { fg = c["bl"], bold = true },
          Pmenu = { fg = c["tx-2"], bg = c["bg-2"] },
          PmenuSel = { fg = c["tx"], bg = c["ui"] },

          -- === Editor ===
          CursorLine = { bg = c["bg-2"] },
          VirtColumn = { fg = c["ui"] },
          Search = { fg = c["tx"], bg = "#503D02" }, -- yellow-850
          IncSearch = { fg = c["tx"], bg = "#AD8301" }, -- yellow-600
          CurSearch = { fg = c["bg"], bg = c["ye"] },
          Yank = { link = "Search" },
          IblIndent = { fg = c["ui"] },
          IblScope = { fg = c["tx-3"] },

          -- === Diagnostics ===
          DiagnosticUnderlineError = { undercurl = true, sp = c["re"] },
          DiagnosticUnderlineWarn = { undercurl = true, sp = c["ye"] },
          DiagnosticUnderlineInfo = { underline = true, sp = c["cy"] },
          DiagnosticUnderlineHint = { underline = true, sp = c["bl"] },
          DiagnosticUnderlineOk = { underline = true, sp = c["gr"] },
          DiagnosticDeprecated = { strikethrough = true, sp = c["re"] },

          -- === Icons ===
          MiniIconsWhite = { fg = c["tx"] },
          MiniIconsGrey = { fg = c["tx-2"] },
          MiniIconsAzure = { fg = "#66A0C8" }, -- blue-300
          MiniIconsBlue = { fg = c["bl"] },
          MiniIconsCyan = { fg = c["cy"] },
          MiniIconsGreen = { fg = c["gr"] },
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

          -- === NvimTree ===
          NvimTreeNormal = { link = "Normal" },
          NvimTreeNormalNC = { link = "NvimTreeNormal" },
          NvimTreeEndOfBuffer = { link = "NvimTreeNormal" },
          NvimTreeCursorLine = { link = "CursorLine" },
          NvimTreeRootFolder = { fg = c["bl"], bold = true },
          NvimTreeFolderName = { link = "NvimTreeNormal" },
          NvimTreeOpenedFolderName = { link = "NvimTreeNormal" },
          NvimTreeFileIcon = { fg = c["tx-2"] },
          NvimTreeFolderIcon = { link = "NvimTreeFileIcon" },
          NvimTreeFolderArrowOpen = { fg = c["tx-3"] },
          NvimTreeFolderArrowClosed = { link = "NvimTreeFolderArrowOpen" },
          NvimTreeModifiedIcon = { link = "NvimTreeNormal" },
          NvimTreeIndentMarker = { link = "IblIndent" },
          NvimTreeGitNewIcon = { fg = "#A0AF54" }, -- green-300
          NvimTreeGitStagedIcon = { link = "NvimTreeGitNewIcon" },
          NvimTreeGitDirtyIcon = { fg = "#EC8B49" }, -- orange-300
          NvimTreeGitDeletedIcon = { fg = c["re"] }, -- red-400
          NvimTreeGitMergeIcon = { fg = c["re"], bold = true },

          -- === Telescope ===
          TelescopeNormal = { link = "NormalFloat" },
          TelescopeBorder = { link = "FloatBorder" },
          TelescopeTitle = { link = "FloatTitle" },
          TelescopeSelection = { bg = c["ui"] },
          TelescopeSelectionCaret = { fg = c["re"], bg = c["ui"] },

          -- === Satellite ===
          SatelliteBar = { bg = c["tx-3"] },

          -- === Alpha ===
          AlphaHeader1 = { fg = c["bl"] },
          AlphaHeader2 = { fg = c["gr"] },
          AlphaHeaderVersion = { fg = c["tx-3"] },
          AlphaButton = { fg = c["tx-2"] },
          AlphaButtonIcon = { link = "AlphaButton" },
          AlphaButtonShortcut = { fg = c["tx-3"] },

          -- === Barbar ===
          BufferCurrent = { fg = c["tx"], bg = c["bg"] },
          BufferCurrentSign = { fg = c["ui-2"], bg = c["bg"] },
          BufferCurrentMod = { link = "BufferCurrent" },
          BufferCurrentModBtn = { link = "BufferCurrentMod" },
          BufferCurrentERROR = { fg = c["re"], bg = c["bg"] },
          BufferCurrentWARN = { fg = c["ye"], bg = c["bg"] },

          BufferVisible = { fg = c["tx-2"], bg = c["bg-2"] },
          BufferVisibleSign = { fg = c["ui-2"], bg = c["bg-2"] },
          BufferVisibleMod = { link = "BufferVisible" },
          BufferVisibleModBtn = { link = "BufferVisibleMod" },
          BufferVisibleERROR = { fg = c["re"], bg = c["bg-2"] },
          BufferVisibleWARN = { fg = c["ye"], bg = c["bg-2"] },

          BufferInactive = { fg = c["tx-2"], bg = c["bg-2"] },
          BufferInactiveSign = { fg = c["ui-2"], bg = c["bg-2"] },
          BufferInactiveMod = { link = "BufferInactive" },
          BufferInactiveModBtn = { link = "BufferInactiveMod" },
          BufferInactiveERROR = { fg = c["re"], bg = c["bg-2"] },
          BufferInactiveWARN = { fg = c["ye"], bg = c["bg-2"] },

          BufferTabpageFill = { bg = c["bg-2"] },
          BufferTabpages = { fg = c["tx-2"], bg = c["bg-2"] },
          BufferTabpagesSep = { link = "BufferTabPages" },
          BufferOffset = { link = "NvimTreeRootFolder" },
        },
      })

      -- === LuaLine ===
      _G.lualine_theme = {
        LuaLineNormal = { fg = c["bg"], bg = c["bl"], gui = "bold" },
        LuaLineInsert = { fg = c["bg"], bg = c["gr"], gui = "bold" },
        LuaLineVisual = { fg = c["bg"], bg = c["pu"], gui = "bold" },
        LuaLineReplace = { fg = c["bg"], bg = c["re"], gui = "bold" },
        LuaLineCommand = { fg = c["bg"], bg = c["or"], gui = "bold" },
        LuaLineBranch = { fg = c["tx"] },
        LuaLineSurfaceSecondary = { fg = c["tx-2"], bg = c["ui"] },
        LuaLineSurfaceTertiary = { fg = c["tx-2"], bg = c["bg-2"] },
        LuaLineDiffAdd = { fg = c["gr"] },
        LuaLineDiffChange = { fg = c["or"] },
        LuaLineDiffDelete = { fg = c["re"] },
      }
    end,
  },
}
