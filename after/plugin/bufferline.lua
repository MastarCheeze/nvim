vim.pack.add({
  "https://github.com/romgrk/barbar.nvim",
  "https://github.com/tiagovla/scope.nvim", -- Tabs have their own buffer scope
})

-- TODO: Remove bufferline completely, use vim marks
vim.g.barbar_auto_setup = false
require("barbar").setup({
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
})

require("scope").setup()
