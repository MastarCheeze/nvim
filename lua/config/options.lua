local o = vim.opt

-- UI
o.confirm = true -- ask to save unsaved buffers before quitting
o.splitright = true
o.splitbelow = true
o.winborder = "none"

-- Gutter
o.number = true
o.relativenumber = true
o.signcolumn = "yes"
o.fillchars = { eob = " " } -- remove '~' characters from the gutter

-- Editor
o.cursorline = true -- highlights the current cursor line & line number
o.textwidth = 100 -- line wrap length
o.colorcolumn = "100" -- editor ruler
o.wrap = false
o.scrolloff = 4
o.sidescrolloff = 8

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

-- Editing
o.mouse = "a"
o.mousemodel = "extend" -- disable the right click mouse menu
o.formatoptions = "jrocql/" -- text formatting options
o.undofile = true -- persistent undo across sessions
o.clipboard = "unnamedplus" -- use system clipboard as default
o.virtualedit = "block" -- Allow free cursor movement in visual block mode
o.updatetime = 250 -- completion & diagnostics update frequency
o.timeoutlen = 300 -- time to wait for mapped sequence to complete (e.g. leader keys)
