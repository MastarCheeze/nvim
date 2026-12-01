vim.pack.add({ "https://github.com/folke/which-key.nvim" })

require("which-key").setup({
  preset = "helix",
  delay = 500,
  win = {
    border = "rounded",
    padding = { 1, 2 },
  },
  icons = {
    breadcrumb = "›",
  },
})

vim.keymap.set({ "n", "i", "x" }, "<C-S-/>", function()
  require("which-key").show({ global = false })
end, { desc = "Show buffer local keymaps (which-key)" })
