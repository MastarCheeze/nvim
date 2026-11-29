local o = vim.opt
-- FIX: make K vim.buf.hover have proper padding

-- UI
o.confirm = true -- ask to save unsaved buffers before quitting
o.splitright = true
o.splitbelow = true
o.fillchars:append({
  horiz = "━",
  horizup = "┻",
  horizdown = "┳",
  vert = "┃",
  vertleft = "┫",
  vertright = "┣",
  verthoriz = "╋",
})
o.winborder = "none"

-- Gutter
o.number = true
o.relativenumber = true
o.signcolumn = "yes"
o.fillchars:append({ eob = " " }) -- remove '~' characters from the gutter

-- Editor
o.cursorline = true -- highlights the current cursor line & line number
o.textwidth = 100 -- line wrap length
o.colorcolumn = "+1" -- editor ruler
o.wrap = false
o.scrolloff = 8

-- Statusline
o.laststatus = 3 -- display a single global statusline
o.showmode = false -- hide redundant mode indicator in command bar

-- Indentation
o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.softtabstop = 2
o.autoindent = true

-- Search
o.ignorecase = true
o.smartcase = true
o.incsearch = true
o.gdefault = true
vim.cmd.packadd("nohlsearch") -- Remove search highlights after some time or on insert

-- Editing
o.mouse = "a"
o.mousemodel = "extend" -- disable the right click mouse menu
o.formatoptions = "jrocql/" -- text formatting options
o.undofile = true -- persistent undo across sessions
o.clipboard = "unnamedplus" -- use system clipboard as default
o.virtualedit = "block" -- Allow free cursor movement in visual block mode

-- Diagnostics
vim.diagnostic.config({
  severity_sort = true,
  virtual_text = { prefix = "●" },
  -- diagnostic symbols in the gutter
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "󰅚",
      [vim.diagnostic.severity.WARN] = "󰀪",
      [vim.diagnostic.severity.INFO] = "󰋽",
      [vim.diagnostic.severity.HINT] = "󰌶",
    },
  },
})
