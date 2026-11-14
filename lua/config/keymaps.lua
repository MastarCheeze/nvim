local map = vim.keymap.set

-- Write buffer
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" })

-- Window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to window below" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to window above" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })
map("n", "<C-w>d", "<C-w>c", { desc = "Close window" })

-- Keep cursor centered on half-page jumps
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")

-- Miscellaneous
map({ "n", "v" }, "<leader>d", '"_d') -- delete to void register
map("n", "<leader>a", "ggVG", { desc = "Select all" })
map("n", "<leader>r", ":%s/", { desc = "Replace text" })
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Highlight text on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight selection on yank",
  group = vim.api.nvim_create_augroup("TextYankHighlight", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ higroup = "Search", timeout = 200 })
  end,
})

-- Remove search highlights after some time or on insert
vim.cmd("packadd nohlsearch")
