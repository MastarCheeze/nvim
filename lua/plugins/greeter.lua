return {
  "goolord/alpha-nvim",
  event = "VimEnter",
  dependencies = { "nvim-mini/mini.icons" },
  config = function()
    local alpha = require("alpha")
    local banner = require("config.banners")

    -- Hero
    local header = {
      type = "text",
      val = banner.text,
      opts = {
        position = "center",
        hl = banner.hl,
      },
    }

    local version = {
      type = "text",
      val = string.format("%" .. #banner.text[1] .. "s", "v" .. tostring(vim.version())),
      opts = {
        position = "center",
        hl = "AlphaHeaderVersion",
      },
    }

    local hero = {
      type = "group",
      val = { header, version },
      opts = { spacing = 1 },
    }

    -- Buttons
    local button_width = 35

    local function button(icon, label, sc, on_press)
      return {
        type = "button",
        val = icon .. "  " .. label,
        on_press = on_press,
        opts = {
          position = "center",
          width = button_width,
          shortcut = sc,
          align_shortcut = "right",
          cursor = button_width - 1,
          hl = { { "AlphaButtonIcon", 0, 1 }, { "AlphaButton", 1, -1 } },
          hl_shortcut = "AlphaButtonShortcut",
          keymap = { "n", sc, on_press, { noremap = true, nowait = true, desc = label } },
        },
      }
    end

    local buttons = {
      type = "group",
      val = {
        button("󰈔", "New file", "n", function()
          vim.cmd("enew")
        end),
        button("󱋡", "Recent files", "o", function()
          require("telescope.builtin").oldfiles()
        end),
        button("󰋚", "Restore last session", "r", function()
          local nvim_tree_api = require("nvim-tree.api")
          local visible = false
          if nvim_tree_api.tree.is_visible() then
            visible = true
          end

          require("persistence").load()
          if visible then
            nvim_tree_api.tree.toggle({ focus = false })
          end
        end),
        { type = "padding", val = 1 },
        button("", "Manage LSPs & tools", "m", function()
          vim.cmd("Mason")
        end),
        button("󰏗", "Manage plugins", "l", function()
          vim.cmd("Lazy")
        end),
      },
      opts = { spacing = 1 },
    }

    alpha.setup({
      layout = {
        {
          type = "padding",
          -- dynamic padding based on current window height
          val = function()
            return math.max(2, math.floor(vim.o.lines * 0.166))
          end,
        },
        hero,
        { type = "padding", val = 1 },
        buttons,
      },
    })

    local group = vim.api.nvim_create_augroup("AlphaWindowSplitKeymaps", { clear = true })

    -- Make split window keymaps open new buffers when alpha is focused
    -- TODO: Either disable split windows, or make greeter disappear (change it into a new buffer)
    -- when window is split
    vim.api.nvim_create_autocmd("User", {
      pattern = "AlphaReady",
      group = group,
      callback = function(event)
        local opts = { buffer = event.buf }
        vim.keymap.set("n", "<C-w>v", "<cmd>vnew<CR>", opts)
        vim.keymap.set("n", "<C-w>s", "<cmd>new<CR>", opts)
        vim.keymap.set("n", "<C-w><C-v>", "<cmd>vnew<CR>", opts)
        vim.keymap.set("n", "<C-w><C-s>", "<cmd>new<CR>", opts)
      end,
    })

    -- Hotfix to center alpha window when new split windows are created
    vim.api.nvim_create_autocmd({ "WinResized", "WinEnter", "WinLeave" }, {
      group = group,
      callback = function()
        for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
          local buf = vim.api.nvim_win_get_buf(win)
          if vim.api.nvim_get_option_value("filetype", { buf = buf }) == "alpha" then
            vim.api.nvim_win_call(win, function()
              vim.cmd("normal! 0gg")
            end)
          end
        end
      end,
    })
  end,
}
