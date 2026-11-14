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

  -- extended a/i textobjects
  {
    "nvim-mini/mini.ai",
    event = "VeryLazy",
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

  -- multi-cursor
  {
    "mg979/vim-visual-multi",
    event = "VeryLazy",

    init = function()
      vim.g.VM_default_mappings = 0
      vim.g.VM_maps = {
        ["Find Next"] = "<C-n>",
        ["Add Cursor Down"] = "<M-C-Down>",
        ["Add Cursor Up"] = "<M-C-Up>",
        ["Switch Mode"] = "<Tab>",
      }
    end,
  },

  -- smooth scrolling
  {
    "karb94/neoscroll.nvim",
    event = "VeryLazy",

    opts = {
      easing = "cubic",
      duration_multiplier = 0.375,
      hide_cursor = false,
    },
  },
}
