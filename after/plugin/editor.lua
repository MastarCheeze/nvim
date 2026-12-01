vim.pack.add({
  "https://github.com/kylechui/nvim-surround", -- Add/change/delete surrounding delimiters
  "https://github.com/windwp/nvim-autopairs", -- Automatically insert closing pairs
  "https://github.com/windwp/nvim-ts-autotag", -- Automatically insert closing tags (html, xml, ...)
  "https://github.com/abecodes/tabout.nvim", -- Press tab to skip out of closing pair in insert mode
  "https://github.com/Wansmer/treesj", -- Split and join lists
  "https://github.com/smjonas/inc-rename.nvim", -- Live preview on lsp rename code action
})

-- === Editing ===
require("nvim-surround").setup()

require("nvim-autopairs").setup()
require("nvim-ts-autotag").setup()
require("tabout").setup() ---@diagnostic disable-line: missing-parameter

require("treesj").setup({ use_default_keymaps = false })
vim.keymap.set("n", "gS", require("treesj").toggle, { desc = "Split/join block" })

require("inc_rename").setup() ---@diagnostic disable-line: missing-parameter
vim.keymap.set("n", "grn", function()
  return ":IncRename " .. vim.fn.expand("<cword>")
end, { expr = true, desc = "Rename symbol (prefill word)" })
vim.keymap.set("n", "grN", "<cmd>IncRename ", { expr = true, desc = "Rename symbol" })
