vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

vim.api.nvim_create_autocmd("PackChanged", {
  desc = "Build treesitter parsers",
  group = vim.api.nvim_create_augroup("TreesitterBuild", { clear = true }),
  callback = function()
    vim.cmd("TSUpdate")
  end,
})
