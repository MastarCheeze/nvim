return {
  {
    "echasnovski/mini.icons",

    opts = {
      default = {
        directory = { hl = "MiniIconsGrey" },
      },
      lsp = {
        ["keyword"] = { hl = "MiniIconsWhite" },
        ["enum"] = { hl = "MiniIconsOrange" },
        ["variable"] = { hl = "MiniIconsAzure" },
        ["field"] = { hl = "MiniIconsAzure" },
        ["function"] = { glyph = "", hl = "MiniIconsPurple" },
        ["method"] = { hl = "MiniIconsPurple" },
        ["snippet"] = { hl = "MiniIconsWhite" },
      },
    },

    config = function(_, opts)
      local mini_icons = require("mini.icons")
      mini_icons.setup(opts)
      mini_icons.mock_nvim_web_devicons()
    end,
  },
}
