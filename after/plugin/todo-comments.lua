vim.pack.add({ "https://github.com/folke/todo-comments.nvim" })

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
vim.keymap.set("n", "<leader>t", "<cmd>TodoTelescope<CR>", { desc = "Todos" })

-- Fix highlight color of cursorline for todo comments telescope picker
local keywords = { "TODO", "FUTURE", "FIX" }
local winhl = {}
for _, keyword in ipairs(keywords) do
  table.insert(winhl, "TodoBg" .. keyword .. ":TodoFg" .. keyword)
end

vim.api.nvim_create_autocmd("User", {
  pattern = "TelescopePreviewerLoaded",
  desc = "Cursorline highlight color fix for Todo comments",
  group = vim.api.nvim_create_augroup("TelescopeTodoCommentFix", { clear = true }),
  callback = function()
    vim.schedule(function()
      local buf = vim.api.nvim_get_current_buf()
      local picker = require("telescope.actions.state").get_current_picker(buf)
      vim.wo[picker.results_win].winhl = vim.wo[picker.results_win].winhl
        .. ","
        .. table.concat(winhl, ",")
    end)
  end,
})
