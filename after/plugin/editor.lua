vim.pack.add({
  "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
  "https://github.com/folke/todo-comments.nvim",
  "https://github.com/chrisgrieser/nvim-spider", -- Improved `w`, `e`, `b` movements (e.g. camelcase movement)
  "https://github.com/kylechui/nvim-surround", -- Add/change/delete surrounding delimiters
  "https://github.com/windwp/nvim-autopairs", -- Automatically insert closing pairs
  "https://github.com/windwp/nvim-ts-autotag", -- Automatically insert closing tags (html, xml, ...)
  "https://github.com/abecodes/tabout.nvim", -- Press tab to skip out of closing pair in insert mode
  "https://github.com/Wansmer/treesj", -- Split and join lists
  "https://github.com/smjonas/inc-rename.nvim", -- Live preview on lsp rename code action
})

-- === Treesitter textobjects ===
vim.g.no_plugin_maps = true
require("nvim-treesitter-textobjects").setup({
  select = {
    lookahead = true,
    selection_modes = {
      ["@function.outer"] = "V",
      ["@function.inner"] = "V",
      ["@block.outer"] = "V",
      ["@block.inner"] = "V",
    },
  },
})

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

-- === Todo comments ===
local c = require("flexoki.palette").palette()
require("todo-comments").setup({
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
})
vim.keymap.set("n", "<leader>T", "<cmd>TodoTelescope<CR>", { desc = "Todos" })

-- === Editing ===
local map = vim.keymap.set

require("spider").setup()
map({ "n", "o", "x" }, "w", "<cmd>lua require('spider').motion('w')<CR>")
map({ "n", "o", "x" }, "e", "<cmd>lua require('spider').motion('e')<CR>")
map({ "n", "o", "x" }, "b", "<cmd>lua require('spider').motion('b')<CR>")
map({ "n", "o", "x" }, "ge", "<cmd>lua require('spider').motion('ge')<CR>")

require("nvim-surround").setup()

require("nvim-autopairs").setup()
require("nvim-ts-autotag").setup()
require("tabout").setup() ---@diagnostic disable-line: missing-parameter

require("treesj").setup({ use_default_keymaps = false })
map("n", "gS", require("treesj").toggle, { desc = "Split/join block" })

require("inc_rename").setup() ---@diagnostic disable-line: missing-parameter
map("n", "grn", function()
  return ":IncRename " .. vim.fn.expand("<cword>")
end, { expr = true, desc = "Rename symbol (prefill word)" })
map("n", "grN", "<cmd>IncRename ", { expr = true, desc = "Rename symbol" })
