vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/mason-org/mason-lspconfig.nvim",
  "https://github.com/arborist-ts/arborist.nvim",
  "https://github.com/folke/lazydev.nvim",
})

require("mason").setup()
require("mason-lspconfig").setup()
require("arborist").setup()
require("lazydev").setup({
  library = {
    { path = "${3rd}/luv/library", words = { "vim%.uv", "vim%.async" } },
  },
})
