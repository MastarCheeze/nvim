return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-mini/mini.icons" },
    opts = {
      preset = "helix",
      delay = 1500,
      win = {
        border = "none",
        padding = { 1, 2 },
      },
      icons = {
        breadcrumb = "›",
      },
    },
    keys = {
      {
        "<C-S-/>",
        function()
          require("which-key").show({ global = false })
        end,
        desc = "Show buffer local keymaps (which-key)",
      },
    },
  },
}
