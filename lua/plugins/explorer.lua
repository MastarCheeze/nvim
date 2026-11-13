return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    cmd = "Neotree",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "echasnovski/mini.icons",
    },
    lazy = false, -- neo-tree will lazily load itself

    opts = {
      close_if_last_window = true,
      trash = { command = { "trash" } },
      use_popups_for_input = false,
      use_default_mappings = false,

      window = {
        position = "right",
        mappings = {
          ["<Tab>"] = "select",
          ["<2-LeftMouse>"] = "open",
          ["<CR>"] = "open",
          ["<esc>"] = "cancel",
          ["C"] = "close_node",
          ["z"] = "close_all_subnodes",
          ["Z"] = "expand_all_subnodes",
          ["a"] = "add",
          ["A"] = "add_directory",
          ["d"] = "trash",
          ["u"] = "undo",
          ["U"] = "restore_from_trash",
          ["i"] = "show_file_details",
          ["r"] = "rename_basename",
          ["R"] = "rename",
          ["y"] = "copy_to_clipboard",
          ["x"] = "cut_to_clipboard",
          ["p"] = "paste_from_clipboard",
          ["c"] = "copy",
          ["m"] = "move",
          ["?"] = "show_help",
          ["<"] = "prev_source",
          [">"] = "next_source",
        },
      },

      filesystem = {
        filtered_items = {
          visible = true,
          hide_dotfiles = false,
          never_show = {
            ".git",
            ".DS_Store",
            "__pycache__",
          },
          show_hidden_count = false,
          mappings = {
            ["H"] = "toggle_hidden",
            ["<bs>"] = "navigate_up",
            ["."] = "set_root",
          },
        },
        hijack_netrw_behavior = "disabled",
        use_libuv_file_watcher = true,
      },

      default_component_configs = {
        modified = {
          symbol = "●",
          highlight = "NeoTreeModified",
        },
        git_status = {
          symbols = {
            added = "A",
            deleted = "D",
            modified = "M",
            renamed = "R",
            untracked = "U",
            ignored = "",
            unstaged = "",
            staged = "",
            conflict = "󱈸",
          },
        },
        diagnostics = {
          symbols = {
            hint = "󰌶",
            info = "󰋽",
            warn = "󰀪",
            error = "󰅚",
          },
        },
        -- Mini.icons as icon provider
        icon = {
          selected = "▐",
          provider = function(icon, node)
            local text, hl
            local icons = require("mini.icons")
            if node.type == "file" then -- if it's a file, set the text/hl
              text, hl = icons.get("file", node.name)
            elseif node.type == "directory" then -- get directory icons
              text, hl = icons.get("directory", node.name)
              -- only set the icon text if it is not expanded
              if node:is_expanded() then
                text = nil
              end
            end

            -- set the icon text/highlight only if it exists
            if text then
              icon.text = text
            end
            if hl then
              icon.highlight = hl
            end
          end,
        },
      },
    },

    config = function(_, opts)
      require("neo-tree").setup(opts)

      local function toggle_explorer()
        if vim.bo.filetype == "neo-tree" then
          vim.cmd("Neotree close")
          vim.cmd("wincmd =")
        else
          vim.cmd("Neotree focus")
          vim.cmd("wincmd =")
        end
      end
      vim.keymap.set("n", "<leader>e", toggle_explorer, { desc = "Toggle explorer" })
    end,
  },
}
