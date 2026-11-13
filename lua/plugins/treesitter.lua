return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
  },

  {
    "arborist-ts/arborist.nvim",
    lazy = false,
    opts = {},
  },
}
