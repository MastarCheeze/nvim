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

return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
  },

  {
    "mason-org/mason.nvim",
    opts = {},
  },

  {
    "mason-org/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
    opts = {},
  },

  {
    "folke/lazydev.nvim",
    ft = "lua", -- only load on lua files
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },

  {
    "smjonas/inc-rename.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("inc_rename").setup({})

      vim.keymap.set("n", "grn", function()
        return ":IncRename " .. vim.fn.expand("<cword>")
      end, { expr = true, desc = "Rename symbol (prefill word)" })

      vim.keymap.set("n", "grN", "<cmd>IncRename ", { expr = true, desc = "Rename symbol" })
    end,
  },
}
