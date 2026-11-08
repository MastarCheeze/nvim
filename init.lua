vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Require core configuration files
require("config.options")
require("config.keymaps")
require("config.lazy")

vim.cmd.colorscheme("flexoki-dark")

