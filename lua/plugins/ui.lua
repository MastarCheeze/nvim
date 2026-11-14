return {
  -- Indent guides
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    ---@module "ibl"
    ---@type ibl.config
    opts = {
      indent = { char = "┊" },
      scope = { show_start = false, show_end = false },
    },
  },

  -- Ruler
  {
    "lukas-reineke/virt-column.nvim",
    opts = { char = "▏", highlight = "VirtColumn" },
  },

  -- Scrollbar
  { "lewis6991/satellite.nvim", opts = {} },
}
