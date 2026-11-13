return {
  "nvim-telescope/telescope.nvim",
  version = "*",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },

  opts = {
    defaults = {
      -- UI config
      prompt_prefix = "",
      selection_caret = "▋ ",
      entry_prefix = "  ",
      results_title = false,
      dynamic_preview_title = true,

      -- Layout config
      layout_config = {
        horizontal = {
          width = 0.8,
          height = 0.8,
          preview_width = 0.5,
        },
      },
      border = true,
      borderchars = {
        prompt = { "─", " ", " ", " ", " ", " ", " ", " " },
        results = { " ", " ", " ", " ", " ", " ", " ", " " },
        preview = { " ", " ", " ", "⎸", " ", " ", " ", " " },
      },

      -- File ignore patterns
      file_ignore_patterns = {
        ".git/",
        "node_modules/",
        "__pycache__/",
        ".DS_Store",
        "target/",
        "build/",
        "dist/",
      },

      -- Keymaps
      mappings = {
        i = {
          ["<C-y>"] = "select_default",
        },
      },
    },

    -- Pickers
    pickers = {
      find_files = {
        hidden = true,
      },
    },
  },

  config = function(_, opts)
    require("telescope").setup(opts)

    local map = vim.keymap.set
    local builtin = require("telescope.builtin")

    map("n", "<leader>f", builtin.find_files, { desc = "Files" })
    map("n", "<leader>g", builtin.live_grep, { desc = "Grep" })
    map("n", "<leader>v", builtin.diagnostics, { desc = "Diagnostics" })
  end,
}
