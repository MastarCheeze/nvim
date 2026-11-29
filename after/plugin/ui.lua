vim.pack.add({
  "https://github.com/lewis6991/gitsigns.nvim", -- Git gutter signs
  "https://github.com/lukas-reineke/indent-blankline.nvim", -- Indent guides
  "https://github.com/lukas-reineke/virt-column.nvim", -- Ruler
  "https://github.com/lewis6991/satellite.nvim", -- Scrollbar
})

require("gitsigns").setup()

require("ibl").setup({
  indent = { char = "┊" },
  scope = { show_start = false, show_end = false },
})

require("virt-column").setup({
  char = "▏",
  highlight = "VirtColumn",
})

require("satellite").setup()
