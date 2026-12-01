vim.pack.add({ "https://github.com/nvim-mini/mini.icons" })

local icons = require("mini.icons")
icons.setup({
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
})

icons.mock_nvim_web_devicons()
