vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/mason-org/mason-lspconfig.nvim",
  "https://github.com/arborist-ts/arborist.nvim",
  "https://github.com/folke/lazydev.nvim",
})

vim.diagnostic.config({
  severity_sort = true,
  virtual_text = { prefix = "●" },
  -- diagnostic symbols in the gutter
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "󰅚",
      [vim.diagnostic.severity.WARN] = "󰀪",
      [vim.diagnostic.severity.INFO] = "󰋽",
      [vim.diagnostic.severity.HINT] = "󰌶",
    },
  },
})

require("mason").setup()
require("lazydev").setup({
  library = {
    { path = "${3rd}/luv/library", words = { "vim%.uv", "vim%.async" } },
  },
})
require("mason-lspconfig").setup()
require("arborist").setup()
