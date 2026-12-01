vim.pack.add({ "https://github.com/nvim-tree/nvim-tree.lua" })

require("nvim-tree").setup({
  tab = {
    sync = {
      open = true,
      close = true,
    },
  },
  actions = {
    open_file = {
      window_picker = {
        enable = false,
      },
    },
  },

  view = {
    side = "right",
    width = 40,
    signcolumn = "no",
  },
  renderer = {
    -- root_folder_label = false,
    highlight_git = "name",
    special_files = {},
    decorators = { "Modified", "Diagnostics", "Git", "Copied", "Cut" },
    icons = {
      modified_placement = "after",
      diagnostics_placement = "right_align",
      git_placement = "right_align",
      glyphs = {
        git = {
          unstaged = "M",
          staged = "A",
          deleted = "D",
          renamed = "R",
          untracked = "U",
          ignored = "",
          unmerged = "󱈸",
        },
      },
      web_devicons = { folder = { enable = true } },
    },
    indent_markers = {
      enable = true,
    },
  },
  modified = {
    enable = true,
    show_on_dirs = true,
    show_on_open_dirs = false,
  },
  diagnostics = {
    enable = true,
    icons = {
      error = "󰅚",
      warning = "󰀪",
      info = "󰋽",
      hint = "󰌶",
    },
    show_on_dirs = true,
    show_on_open_dirs = false,
  },
  git = {
    show_on_dirs = true,
    show_on_open_dirs = false,
  },

  sort = {
    sorter = "filetype",
  },
  filters = {
    dotfiles = false,
    git_ignored = false,
    custom = {
      "^\\.git$",
      "^\\.DS_Store$",
      "^\\.venv$",
      "^__pycache__$",
      "^*\\.pyc",
    },
  },

  on_attach = function(bufnr)
    local api = require("nvim-tree.api")

    local function map(modes, lhs, rhs, desc)
      local opts = { desc = "Explorer" .. desc, buffer = bufnr, silent = true, nowait = true }
      vim.keymap.set(modes, lhs, rhs, opts)
    end

    local function nop(modes, lhs)
      local opts = { buffer = bufnr, silent = true, nowait = true }
      vim.keymap.set(modes, lhs, "<NOP>", opts)
    end

    -- Navigation
    map("n", "<CR>", api.node.open.edit, "Open")
    map("n", "<2-LeftMouse>", api.node.open.edit, "Open")
    map("n", "}", api.node.navigate.sibling.next, "Next sibling")
    map("n", "{", api.node.navigate.sibling.prev, "Previous sibling")
    map("n", "<BS>", api.node.navigate.parent, "Parent directory")
    map("n", "<C-]>", api.tree.change_root_to_node, "Change directory")
    map("n", "E", api.tree.expand_all, "Expand all")
    map("n", "W", api.tree.collapse_all, "Collapse All")
    -- map("n", "H", api.filter.dotfiles.toggle, "Filter dotfiles")
    -- map("n", "I", api.filter.git.ignored.toggle, "Filter git ignored")

    -- Filesystem
    map("n", "a", api.fs.create, "Create file/directory")
    map("n", "r", api.fs.rename_basename, "Rename")
    map("n", "R", api.fs.rename, "Rename with extension")
    map({ "n", "x" }, "d", api.fs.trash, "Trash")
    map({ "n", "x" }, "c", api.fs.copy.node, "Copy")
    map({ "n", "x" }, "x", api.fs.cut, "Cut")
    map("n", "p", api.fs.paste, "Paste")

    -- Misc
    map({ "n", "x" }, "gy", api.fs.copy.absolute_path, "Copy absolute path")
    map("n", "gx", api.node.run.system, "Open with default application")
    map("n", "i", api.node.show_info_popup, "Info")
    map("n", "g?", api.tree.toggle_help, "Help")

    -- Remove window keymaps
    nop("n", "<C-w>v")
    nop("n", "<C-w><C-v>")
    nop("n", "<C-w>s")
    nop("n", "<C-w><C-s>")
    nop("n", "<C-w>x")
    nop("n", "<C-w><C-x>")
  end,

  ui = { confirm = { default_yes = true } },
})

local map = vim.keymap.set

-- Open/close keymaps
local api = require("nvim-tree.api")
map("n", "<leader>e", function()
  api.tree.toggle({ focus = false })
end, { desc = "Toggle explorer" })
map("n", "<leader>E", api.tree.focus, { desc = "Focus explorer" })

-- === Colors ===
local c = require("flexoki.palette").palette()
local function hl(name, val)
  vim.api.nvim_set_hl(0, name, val)
end

hl("NvimTreeNormal", { link = "Normal" })
hl("NvimTreeNormalNC", { link = "NvimTreeNormal" })
hl("NvimTreeEndOfBuffer", { link = "NvimTreeNormal" })
hl("NvimTreeCursorLine", { link = "CursorLine" })
hl("NvimTreeRootFolder", { fg = c["bl"], bold = true })
hl("NvimTreeFolderName", { link = "NvimTreeNormal" })
hl("NvimTreeOpenedFolderName", { link = "NvimTreeNormal" })
hl("NvimTreeFileIcon", { fg = c["tx-2"] })
hl("NvimTreeFolderIcon", { link = "NvimTreeFileIcon" })
hl("NvimTreeFolderArrowOpen", { fg = c["tx-3"] })
hl("NvimTreeFolderArrowClosed", { link = "NvimTreeFolderArrowOpen" })
hl("NvimTreeModifiedIcon", { link = "NvimTreeNormal" })
hl("NvimTreeIndentMarker", { link = "IblIndent" })
hl("NvimTreeGitNewIcon", { fg = "#A0AF54" }) -- green-300
hl("NvimTreeGitStagedIcon", { link = "NvimTreeGitNewIcon" })
hl("NvimTreeGitDirtyIcon", { fg = "#EC8B49" }) -- orange-300
hl("NvimTreeGitDeletedIcon", { fg = c["re"] })
hl("NvimTreeGitMergeIcon", { fg = c["re"], bold = true })
