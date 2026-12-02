vim.pack.add({
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-telescope/telescope.nvim",
  "https://github.com/nvim-telescope/telescope-frecency.nvim",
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
    ["frecency"] = {
      default_workspace = "CWD",
      show_filter_column = false,
      prompt_title = "Files",
    },
  },
})

local map = vim.keymap.set
local builtin = require("telescope.builtin")
map("n", "<leader>f", telescope.extensions.frecency.frecency, { desc = "Files" })
map("n", "<leader>b", function()
  builtin.buffers({ sort_mru = true })
end, { desc = "Buffers" })
map("n", "<leader>u", builtin.live_grep, { desc = "Grep" })
map("n", "<leader>x", builtin.diagnostics, { desc = "Diagnostics" })
map("n", "<leader>g", builtin.git_status, { desc = "Git status" })

telescope.load_extension("ui-select")
telescope.load_extension("frecency")

-- === Colors ===
local c = require("flexoki.palette").palette()
local function hl(name, val)
  vim.api.nvim_set_hl(0, name, val)
end

hl("TelescopeNormal", { bg = c["bg-2"] })
hl("TelescopeBorder", { fg = c["ui-3"], bg = c["bg-2"] })
hl("TelescopeTitle", { fg = c["bl"], bg = c["bg-2"] })
hl("TelescopeSelection", { bg = c["ui"] })
hl("TelescopeSelectionCaret", { fg = c["tx-3"], bg = c["ui"] })
hl("TelescopeMatching", { fg = c["tx-2"] })
hl("TelescopePathSeparator", { link = "TelescopeNormal" })
hl("TelescopeResultsDiffAdd", { fg = c["gr"] })
hl("TelescopeResultsDiffChange", { fg = c["or"] })
hl("TelescopeResultsDiffDelete", { fg = c["re"] })
hl("TelescopeResultsDiffUntracked", { fg = c["tx-3"] })

-- === Dim background when picker is open ===
-- https://github.com/nvim-telescope/telescope.nvim/issues/3020#issuecomment-2439446111
local blend = 66

vim.api.nvim_create_autocmd("FileType", {
  pattern = "TelescopePrompt",
  callback = function(ctx)
    local backdropName = "TelescopeBackdrop"
    local telescopeBufnr = ctx.buf

    -- `Telescope` does not set a zindex, so it uses the default value
    -- of `nvim_open_win`, which is 50: https://neovim.io/doc/user/api.html#nvim_open_win()
    local telescopeZindex = 50

    local backdropBufnr = vim.api.nvim_create_buf(false, true)
    local winnr = vim.api.nvim_open_win(backdropBufnr, false, {
      relative = "editor",
      border = "none",
      row = 0,
      col = 0,
      width = vim.o.columns,
      height = vim.o.lines,
      focusable = false,
      style = "minimal",
      zindex = telescopeZindex - 1, -- ensure it's below the reference window
    })

    vim.api.nvim_set_hl(0, backdropName, { bg = "#000000", default = true })
    vim.wo[winnr].winhighlight = "Normal:" .. backdropName
    vim.wo[winnr].winblend = blend
    vim.bo[backdropBufnr].buftype = "nofile"

    -- close backdrop when the reference buffer is closed
    vim.api.nvim_create_autocmd({ "WinClosed", "BufLeave" }, {
      once = true,
      buffer = telescopeBufnr,
      callback = function()
        if vim.api.nvim_win_is_valid(winnr) then
          vim.api.nvim_win_close(winnr, true)
        end
        if vim.api.nvim_buf_is_valid(backdropBufnr) then
          vim.api.nvim_buf_delete(backdropBufnr, { force = true })
        end
      end,
    })
  end,
})
