vim.pack.add({ "https://github.com/goolord/alpha-nvim" })

local alpha = require("alpha")
local banner = require("banners")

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
      keymap = { "n", sc, on_press, { nowait = true, desc = label } },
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
    button("󰏗", "Manage plugins", "p", function()
      vim.pack.update()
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

local group = vim.api.nvim_create_augroup("AlphaEvents", { clear = true })

-- Disable some keybinds in alpha
vim.api.nvim_create_autocmd("User", {
  desc = "Disable some keybinds in Alpha",
  pattern = "AlphaReady",
  group = group,
  callback = function(event)
    local function nop(modes, lhs)
      vim.keymap.set(modes, lhs, "<NOP>", { buffer = event.buf, silent = true, nowait = true })
    end

    -- Disable scrolling
    nop("n", "<C-u>")
    nop("n", "<C-d>")
    nop("n", "<ScrollWheelUp>")
    nop("n", "<ScrollWheelDown>")
    nop("n", "<ScrollWheelLeft>")
    nop("n", "<ScrollWheelRight>")
    nop("n", "<S-ScrollWheelUp>")
    nop("n", "<S-ScrollWheelDown>")
    nop("n", "<C-ScrollWheelUp>")
    nop("n", "<C-ScrollWheelDown>")

    -- Disable window keymaps
    nop("n", "<C-w>d")
    nop("n", "<C-w><C-d>")
    nop("n", "<C-w>v")
    nop("n", "<C-w><C-v>")
    nop("n", "<C-w>s")
    nop("n", "<C-w><C-s>")
    nop("n", "<C-w>x")
    nop("n", "<C-w><C-x>")
  end,
})

-- Hotfix to center alpha window when new split windows are created
vim.api.nvim_create_autocmd({ "WinResized", "WinEnter", "WinLeave" }, {
  desc = "Center Alpha on window resize",
  group = group,
  callback = function()
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
      local buf = vim.api.nvim_win_get_buf(win)
      if vim.bo[buf].filetype == "alpha" then
        vim.api.nvim_win_call(win, function()
          vim.cmd("normal! 0gg")
        end)
      end
    end
  end,
})

-- === Colors ===
local c = require("flexoki.palette").palette()
local function hl(name, val)
  vim.api.nvim_set_hl(0, name, val)
end

hl("AlphaHeader1", { fg = c["bl"] })
hl("AlphaHeader2", { fg = c["gr"] })
hl("AlphaHeaderVersion", { fg = c["tx-3"] })
hl("AlphaButton", { fg = c["tx-2"] })
hl("AlphaButtonIcon", { link = "AlphaButton" })
hl("AlphaButtonShortcut", { fg = c["tx-3"] })
