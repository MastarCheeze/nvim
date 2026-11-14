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

  -- extended textobjects
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    init = function()
      vim.g.no_plugin_maps = true
    end,

    -- For a list of querystrings, see
    -- https://github.com/nvim-treesitter/nvim-treesitter-textobjects/blob/main/BUILTIN_TEXTOBJECTS.md
    opts = {
      select = {
        lookahead = true,
        selection_modes = {
          ["@function.outer"] = "V",
          ["@function.inner"] = "V",
          ["@block.outer"] = "V",
          ["@block.inner"] = "V",
        },
      },
    },

    config = function(_, opts)
      require("nvim-treesitter-textobjects").setup(opts)

      local function textobject(keymap, querystring, keymap_opts)
        vim.keymap.set({ "x", "o" }, keymap, function()
          require("nvim-treesitter-textobjects.select").select_textobject(querystring, "textobjects")
        end, keymap_opts)
      end

      local function goto_next(keymap, querystring, keymap_opts)
        vim.keymap.set({ "n", "x", "o" }, keymap, function()
          require("nvim-treesitter-textobjects.move").goto_next_start(querystring, "textobjects")
        end, keymap_opts)
      end

      local function goto_previous(keymap, querystring, keymap_opts)
        vim.keymap.set({ "n", "x", "o" }, keymap, function()
          require("nvim-treesitter-textobjects.move").goto_previous_start(querystring, "textobjects")
        end, keymap_opts)
      end

      textobject("af", "@function.outer", { desc = "Around function" })
      textobject("if", "@function.inner", { desc = "Inside function" })
      goto_previous("[f", "@function.outer", { desc = "Go to previous function" })
      goto_next("]f", "@function.outer", { desc = "Go to next function" })

      textobject("ab", "@block.outer", { desc = "Around block" })
      textobject("ib", "@block.inner", { desc = "Inside block" })
      goto_previous("[b", "@block.outer", { desc = "Go to previous block" })
      goto_next("]b", "@block.outer", { desc = "Go to next block" })

      textobject("aa", "@parameter.outer", { desc = "Around argument/parameter" })
      textobject("ia", "@parameter.inner", { desc = "Inside argument/parameter" })
      goto_previous("[a", "@parameter.inner", { desc = "Go to previous parameter" })
      goto_next("]a", "@parameter.inner", { desc = "Go to next parameter" })

      textobject("ac", "@comment.outer", { desc = "Around comment" })
      textobject("ic", "@comment.inner", { desc = "Inside comment" })
    end,
  },
}
