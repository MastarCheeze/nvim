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

-- === Colors ===
local c = require("flexoki.palette").palette()
local function hl(name, val)
  vim.api.nvim_set_hl(0, name, val)
end

hl("MiniIconsWhite", { fg = c["tx"] })
hl("MiniIconsGrey", { fg = c["tx-2"] })
hl("MiniIconsAzure", { fg = "#66A0C8" }) -- blue-300
hl("MiniIconsBlue", { fg = c["bl"] })
hl("MiniIconsCyan", { fg = c["cy"] })
hl("MiniIconsGreen", { fg = c["gr"] })
hl("MiniIconsOrange", { fg = c["or"] })
hl("MiniIconsPurple", { fg = c["pu"] })
hl("MiniIconsRed", { fg = c["re"] })
hl("MiniIconsYellow", { fg = c["ye"] })
