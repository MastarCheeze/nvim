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

  local wins = 0
  for _, id in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    if vim.api.nvim_win_get_config(id).relative ~= "" then
      goto continue
    end

    local cur = vim.api.nvim_win_get_buf(id)
    if vim.bo[cur].filetype == "NvimTree" then
      goto continue
    end

    wins = wins + 1
    ::continue::
  end

  if wins > 1 then
    vim.cmd("close")
    return
  end

  vim.notify("E444: Cannot close last window", vim.log.levels.ERROR)
end, { desc = "Close window" })
map("n", "<C-w><C-d>", "<C-w>d", { remap = true, desc = "Close window" })

-- === Buffer navigation ===
-- map("n", "<C-,>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
-- map("n", "<C-.u>", "<cmd>bnext<CR>", { desc = "Next buffer" })
-- map("n", "<C-b>d", "<cmd>bdelete<CR>", { desc = "Close buffer" })
map("n", "<C-,>", "<cmd>BufferPrevious<CR>", { desc = "Previous buffer" })
map("n", "<C-.>", "<cmd>BufferNext<CR>", { desc = "Next buffer" })
map("n", "<C-M-,>", "<cmd>BufferMovePrevious<CR>", { desc = "Move buffer left" })
map("n", "<C-M-.>", "<cmd>BufferMoveNext<CR>", { desc = "Move buffer right" })
map("n", "<C-b>d", function()
  -- This is just a modified version of
  -- https://github.com/tiagovla/scope.nvim/blob/main/lua/scope/core.lua
  -- This opens the greeter when the last buffer is closed, and also use barbar's tab ordering.

  if vim.bo.filetype == "NvimTree" then
    vim.cmd("close")
    return
  end

  if vim.bo.filetype == "alpha" then
    return
  end

  local scope = require("scope.core")

  local current_tab = vim.api.nvim_get_current_tabpage()
  local current_buf = vim.api.nvim_get_current_buf()

  scope.revalidate()
  local buffers_in_current_tab = scope.cache[current_tab]

  -- Check if the buffer exists in other tabs
  local buffer_exists_in_other_tabs = false
  for tab, buffers in pairs(scope.cache) do
    if tab ~= current_tab then
      for _, buffer in ipairs(buffers) do
        if buffer == current_buf then
          buffer_exists_in_other_tabs = true
          break
        end
      end
    end
    if buffer_exists_in_other_tabs then
      break
    end
  end

  -- If the buffer exists in other tabs, hide it in the current tab
  if buffer_exists_in_other_tabs then
    vim.bo[current_buf].buflisted = false
    if #buffers_in_current_tab > 1 then
      require("barbar.api").goto_buffer_relative(-1)
    else
      vim.api.nvim_exec_autocmds("BufDelete", {})
    end
  else -- Buffer does not exist in other tabs
    if #buffers_in_current_tab == 1 then
      vim.api.nvim_buf_delete(current_buf, {})
    else
      require("barbar.api").goto_buffer_relative(-1)
      vim.api.nvim_buf_delete(current_buf, {})
    end
  end

  -- Update the cache
  scope.revalidate()
end, { desc = "Close buffer" })
map("n", "<C-b><C-d>", "<C-b>d", { remap = true, desc = "Close buffer" })

-- === Tab navigation ===
-- map("n", "<C-t>t", "<cmd>tabnew<CR>", { desc = "New tab" })
map("n", "<C-t>t", function()
  vim.opt.eventignore:append("BufDelete")
  vim.cmd("tabnew")
  local empty = vim.api.nvim_get_current_buf()
  vim.cmd("Alpha")
  vim.api.nvim_buf_delete(empty, {})
  vim.schedule(function()
    vim.opt.eventignore:remove("BufDelete")
  end)
end, { desc = "New tab" })
map("n", "<C-t><C-t>", "<C-t>t", { remap = true, desc = "New tab" })
-- map("n", "<C-t>d", "<cmd>tabclose<CR>", { desc = "Delete tab" })
map("n", "<C-t>d", function()
  local bufs = require("scope.utils").get_valid_buffers()
  if #bufs > 0 then
    if vim.fn.confirm("Tab is not empty. Close it?", "&Yes\n&No", 1) ~= 1 then
      return
    end
  end
  vim.opt.eventignore:append("BufDelete")
  vim.cmd("tabclose")
  vim.opt.eventignore:remove("BufDelete")
end, { desc = "Delete tab" })
map("n", "<C-t><C-d>", "<C-t>d", { remap = true, desc = "Delete tab" })
map("n", "<C-S-,>", "<cmd>tabprevious<CR>", { desc = "Previous tab" })
map("n", "<C-S-.>", "<cmd>tabnext<CR>", { desc = "Next tab" })
