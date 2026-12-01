vim.pack.add({ { src = "https://github.com/kepano/flexoki-neovim", name = "flexoki" } })

local c = require("flexoki.palette").palette()

require("flexoki").setup({
  highlight_groups = {
    WinSeparator = { bg = c["bg"], fg = c["ui"] },
    NormalFloat = { bg = c["ui"] },
    FloatBorder = { fg = c["tx-3"], bg = c["ui"] },
    FloatTitle = { fg = c["bl"], bg = c["ui"] },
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
