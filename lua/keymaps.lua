local map = vim.keymap.set

-- === Editor ===
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" }) -- can't live without this
map("n", "<leader>a", "ggVG", { desc = "Select all" })

-- Stay in visual mode when indenting
map("x", "<", "<gv")
map("x", ">", ">gv")

map({ "n", "x" }, "<leader>d", '"pd', { desc = "Delete to paste register" })
map({ "n", "x" }, "<leader>p", '"pp', { desc = "Paste from paste register" })

map("n", "<leader>r", [[:%s/\v]], { desc = "Find and replace" })
map("x", "<leader>r", function()
  local lines = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), { type = vim.fn.mode() })
  local text = table.concat(lines, "\n")

  -- Escape special regex/substitute characters
  local escaped = vim.fn.escape(text, [[\/.*$^~[]])
  escaped = escaped:gsub("\n", [[\n]])

  return [[:<C-u>%s/\V]] .. escaped .. "/"
end, { expr = true, desc = "Find and replace selection" })

map("n", "grd", vim.diagnostic.open_float, { desc = "Show diagnostics" })

-- === Visual ===
-- Keep cursor centered on half page jumps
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
map("n", "<C-w>x", function()
  -- Respect explorer panel when swapping windows
  local nvim_tree = require("nvim-tree.api")
  local visible = nvim_tree.tree.is_visible()
  if visible then
    nvim_tree.tree.close()
  end
  vim.cmd("wincmd x")
  if visible then
    nvim_tree.tree.toggle({ focus = false })
  end
end, { desc = "Swap current window with next" })
map("n", "<C-w><C-x>", "<C-w>x", { remap = true, desc = "Swap current window with next" })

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
