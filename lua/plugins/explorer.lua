return {
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-mini/mini.icons" },

    opts = {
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

        local map = vim.keymap.set
        local function opts(desc)
          return { desc = "Explorer: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
        end

        -- Navigation
        map("n", "<CR>", api.node.open.edit, opts("Open"))
        map("n", "<2-LeftMouse>", api.node.open.edit, opts("Open"))
        map("n", "}", api.node.navigate.sibling.next, opts("Next sibling"))
        map("n", "{", api.node.navigate.sibling.prev, opts("Previous sibling"))
        map("n", "<BS>", api.node.navigate.parent, opts("Parent directory"))
        -- map("n", "<C-]>", api.tree.change_root_to_node, opts("Change directory"))
        map("n", "E", api.tree.expand_all, opts("Expand all"))
        map("n", "W", api.tree.collapse_all, opts("Collapse All"))
        -- map("n", "H", api.filter.dotfiles.toggle, opts("Filter dotfiles"))
        -- map("n", "I", api.filter.git.ignored.toggle, opts("Filter git ignored"))

        -- Filesystem
        map("n", "a", api.fs.create, opts("Create file/directory"))
        map("n", "r", api.fs.rename_basename, opts("Rename"))
        map("n", "R", api.fs.rename, opts("Rename with extension"))
        map({ "n", "x" }, "d", api.fs.trash, opts("Trash"))
        map({ "n", "x" }, "c", api.fs.copy.node, opts("Copy"))
        map({ "n", "x" }, "x", api.fs.cut, opts("Cut"))
        map("n", "p", api.fs.paste, opts("Paste"))

        -- Misc
        map({ "n", "x" }, "gy", api.fs.copy.absolute_path, opts("Copy absolute path"))
        map("n", "gx", api.node.run.system, opts("Open with default application"))
        map("n", "i", api.node.show_info_popup, opts("Info"))
        map("n", "g?", api.tree.toggle_help, opts("Help"))

        -- Remove window splitting keymaps
        local nop_opts = { buffer = bufnr, noremap = true, silent = true, nowait = true }
        map("n", "<C-w>v", "<NOP>", nop_opts)
        map("n", "<C-w><C-v>", "<NOP>", nop_opts)
        map("n", "<C-w>s", "<NOP>", nop_opts)
        map("n", "<C-w><C-s>", "<NOP>", nop_opts)
      end,

      actions = {
        open_file = {
          window_picker = {
            enable = false,
          },
        },
      },
      ui = { confirm = { default_yes = true } },
    },

    config = function(_, opts)
      require("nvim-tree").setup(opts)

      local api = require("nvim-tree.api")

      -- Toggle keymap
      local function toggle_explorer()
        if api.tree.is_tree_buf(vim.api.nvim_get_current_buf()) then
          api.tree.close()
        else
          api.tree.open()
        end
      end
      vim.keymap.set("n", "<leader>e", toggle_explorer, { desc = "Toggle explorer" })
    end,
  },
}
-- FIX: <C-W>x mustn't affect explorer
