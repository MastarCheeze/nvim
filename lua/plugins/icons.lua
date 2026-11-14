return {
  {
    "nvim-mini/mini.icons",

    opts = {
      default = {
        directory = { hl = "MiniIconsGrey" },
      },
      -- For a list of possible keys, check out:
      -- https://microsoft.github.io/language-server-protocol/specifications/lsp/3.18/specification/
      -- See "SymbolKind" and "CompletionItemKind". Use lowercase key names.
      lsp = {
        ["keyword"] = { hl = "MiniIconsWhite" },
        ["enum"] = { hl = "MiniIconsOrange" },
        ["variable"] = { hl = "MiniIconsAzure" },
        ["field"] = { hl = "MiniIconsAzure" },
        ["function"] = { glyph = "", hl = "MiniIconsPurple" },
        ["method"] = { hl = "MiniIconsPurple" },
        ["snippet"] = { hl = "MiniIconsWhite" },
        ["file"] = { hl = "MiniIconsGrey" },
      },
    },

    config = function(_, opts)
      local mini_icons = require("mini.icons")
      mini_icons.setup(opts)
      mini_icons.mock_nvim_web_devicons()
    end,
  },
}
