vim.pack.add({ "https://github.com/nvim-tree/nvim-tree.lua" })

require("nvim-tree").setup({
  tab = {
    sync = {
      open = true,
      close = true,
    },
  },

  view = {
    side = "right",
    width = 40,
    signcolumn = "no",
  },
  renderer = {
    root_folder_label = false,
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
    -- map("n", "<C-]>", api.tree.change_root_to_node, "Change directory")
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
    nop("n", "<C-w>d")
    nop("n", "<C-w><C-d>")
    nop("n", "<C-w>v")
    nop("n", "<C-w><C-v>")
    nop("n", "<C-w>s")
    nop("n", "<C-w><C-s>")
    nop("n", "<C-w>x")
    nop("n", "<C-w><C-x>")
  end,

  ui = { confirm = { default_yes = true } },
})

-- Toggle keymap
local api = require("nvim-tree.api")
local function toggle_explorer()
  if api.tree.is_tree_buf(vim.api.nvim_get_current_buf()) then
    api.tree.close()
  else
    api.tree.open()
  end
end
vim.keymap.set("n", "<leader>e", toggle_explorer, { desc = "Toggle explorer" })
-- FIX: <C-W>x mustn't affect explorer
