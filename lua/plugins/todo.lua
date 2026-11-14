local c = require("flexoki.palette").palette()

return {
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      signs = false,
      highlight = {
        multiline = true,
      },
      merge_keywords = false,
      keywords = {
        TODO = { color = c["bl"], alt = { "CONTINUE" } },
        FUTURE = { color = c["pu"] },
        FIX = { color = c["re"], alt = { "BUG", "ISSUE" } },
      },
    },
    config = function(_, opts)
      require("todo-comments").setup(opts)
      vim.keymap.set("n", "<leader>T", "<cmd>TodoTelescope<CR>", { desc = "Todos" })
    end,
  },
}
