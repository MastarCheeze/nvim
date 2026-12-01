vim.pack.add({ { src = "https://github.com/kepano/flexoki-neovim", name = "flexoki" } })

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
    IblIndent = { fg = c["ui"] },
    IblScope = { fg = c["tx-3"] },
    SatelliteBar = { bg = c["tx-3"] },
    Search = { fg = c["tx"], bg = "#503D02" }, -- yellow-850
    IncSearch = { fg = c["tx"], bg = "#AD8301" }, -- yellow-600
    CurSearch = { fg = c["bg"], bg = c["ye"] },
    Yank = { link = "Search" },
  },
})

vim.cmd.colorscheme("flexoki-dark")
