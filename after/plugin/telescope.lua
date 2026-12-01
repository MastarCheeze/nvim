vim.pack.add({
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-telescope/telescope.nvim",
  "https://github.com/nvim-telescope/telescope-ui-select.nvim",
})

local telescope = require("telescope")

telescope.setup({
  defaults = {
    -- Behaviour
    scroll_strategy = "limit",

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
    oldfiles = {
      only_cwd = true,
      prompt_title = "Recent Files",
    },
  },

  -- Extensions
  extensions = {
    ["ui-select"] = {
      require("telescope.themes").get_dropdown({
        layout_config = {
          height = 8,
        },
        borderchars = { " ", " ", " ", " ", " ", " ", " ", " " },
      }),
    },
  },
})

local map = vim.keymap.set
local builtin = require("telescope.builtin")
map("n", "<leader>f", builtin.find_files, { desc = "Files" })
map("n", "<leader>o", builtin.oldfiles, { desc = "Recent Files" })
map("n", "<leader>u", builtin.live_grep, { desc = "Grep" })
map("n", "<leader>x", builtin.diagnostics, { desc = "Diagnostics" })
map("n", "<leader>g", builtin.git_status, { desc = "Git status" })

telescope.load_extension("ui-select")

-- === Colors ===
local c = require("flexoki.palette").palette()
local function hl(name, val)
  vim.api.nvim_set_hl(0, name, val)
end

hl("TelescopeNormal", { link = "NormalFloat" })
hl("TelescopeBorder", { link = "FloatBorder" })
hl("TelescopeTitle", { link = "FloatTitle" })
hl("TelescopeSelection", { bg = c["ui"] })
hl("TelescopeSelectionCaret", { fg = c["ui-3"], bg = c["ui"] })
hl("TelescopeMatching", { fg = c["tx-2"] })
hl("TelescopeResultsDiffAdd", { fg = c["gr"] })
hl("TelescopeResultsDiffChange", { fg = c["or"] })
hl("TelescopeResultsDiffDelete", { fg = c["re"] })
hl("TelescopeResultsDiffUntracked", { fg = c["tx-3"] })
