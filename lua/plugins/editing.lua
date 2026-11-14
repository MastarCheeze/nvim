return {
  -- automatically insert closing pairs
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },

  -- automatically insert closing tags (html, xml, ...)
  {
    "windwp/nvim-ts-autotag",
    event = "InsertEnter",
    opts = {},
  },

  -- tab out of closing pairs
  {
    "abecodes/tabout.nvim",
    lazy = false,
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {},
  },

  -- add/change/delete surrounding delimiters
  {
    "kylechui/nvim-surround",
    event = "VeryLazy",
    opts = {},
  },

  -- improved `w`, `e`, `b` movements
  {
    "chrisgrieser/nvim-spider",
    event = "VeryLazy",

    config = function()
      require("spider").setup()

      local map = vim.keymap.set
      map({ "n", "o", "x" }, "w", "<cmd>lua require('spider').motion('w')<CR>")
      map({ "n", "o", "x" }, "e", "<cmd>lua require('spider').motion('e')<CR>")
      map({ "n", "o", "x" }, "b", "<cmd>lua require('spider').motion('b')<CR>")
      map({ "n", "o", "x" }, "ge", "<cmd>lua require('spider').motion('ge')<CR>")
    end,
  },

  -- split and join blocks of code
  {
    "Wansmer/treesj",
    event = "VeryLazy",

    config = function()
      require("treesj").setup({ use_default_keymaps = false })

      vim.keymap.set("n", "gS", require("treesj").toggle, { desc = "Split/join block" })
    end,
  },
}
