return {
  {
    "romgrk/barbar.nvim",
    dependencies = {
      "nvim-mini/mini.icons",
      "lewis6991/gitsigns.nvim",
    },
    init = function()
      vim.g.barbar_auto_setup = false
    end,

    opts = {
      auto_hide = 0,
      animation = false,
      maximum_padding = 2,
      highlight_inactive_file_icons = true,
      icons = {
        separator = { left = "▏" },
        inactive = { separator = { left = "▏", right = "" } },
        diagnostics = {
          enabled = true,
          [vim.diagnostic.severity.ERROR] = { enabled = true, icon = "" },
          [vim.diagnostic.severity.WARN] = { enabled = true, icon = "" },
        },
      },
      sidebar_filetypes = {
        NvimTree = {
          text = vim.fn.fnamemodify(vim.fn.getcwd(), ":~"),
        },
      },
    },
  },

  -- Tabs have their own buffer scope
  { "tiagovla/scope.nvim", opts = {} },
}
