local map = vim.keymap.set

map("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" }) -- can't live without this

-- === Editing ===
map("n", "<leader>a", "ggVG", { desc = "Select all" })

-- Stay in visual mode when indenting
map("v", "<", "<gv")
map("v", ">", ">gv")

map({ "n", "v" }, "<leader>d", '"pd', { desc = "Delete to paste register" })
map({ "n", "v" }, "<leader>p", '"pp', { desc = "Paste from paste register" })

map("n", "grd", vim.diagnostic.open_float, { desc = "Show diagnostics" })
-- TODO: Keymap for replace selected text in visual mode
map("n", "<leader>r", [[:%s/\v]], { desc = "Find and replace" })
map("n", "<leader>R", function()
  return [[:%s/\v]] .. vim.fn.expand("<cword>") .. "/"
end, { expr = true, desc = "Find and replace word under cursor" })

-- TODO: relocate keymaps (see opencode chat)

-- === Visual ===
-- Keep cursor centered
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- === Window navigation ===
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to window below" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to window above" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })
-- map("n", "<C-w>d", "<C-w>c", { desc = "Close window" })
map("n", "<C-w>d", function()
  -- Respect explorer panel when closing windows
  if vim.bo.filetype == "NvimTree" then
    vim.cmd("close")
    return
  end

  if vim.bo.filetype == "alpha" then
    return
  end

  local wins = vim.tbl_filter(function(win)
    return vim.api.nvim_win_get_config(win).relative == ""
      and vim.bo[vim.api.nvim_win_get_buf(win)].filetype ~= "NvimTree"
  end, vim.api.nvim_tabpage_list_wins(0))

  if #wins > 1 then
    vim.cmd("close")
  else
    vim.cmd("Alpha")
  end
end, { desc = "Close window" })
map("n", "<C-w><C-d>", "<C-w>d", { remap = true, desc = "Close window" })

-- === Tab navigation ===
-- map("n", "<C-t>t", "<cmd>tabnew<CR>", { desc = "New tab" })
map("n", "<C-t>t", function()
  vim.cmd("tabnew")
  local empty = vim.api.nvim_get_current_buf()
  vim.cmd("Alpha")
  vim.api.nvim_buf_delete(empty, {})
end, { desc = "New tab" })
map("n", "<C-t><C-t>", "<C-t>t", { remap = true, desc = "New tab" })
map("n", "<C-t>d", "<cmd>tabclose<CR>", { desc = "Delete tab" })
map("n", "<C-t><C-d>", "<C-t>d", { remap = true, desc = "Delete tab" })
map("n", "<C-,>", "<cmd>tabprevious<CR>", { desc = "Previous tab" })
map("n", "<C-.>", "<cmd>tabnext<CR>", { desc = "Next tab" })
