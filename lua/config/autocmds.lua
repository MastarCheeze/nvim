local function augroup(name)
  return vim.api.nvim_create_augroup(name, { clear = true })
end

-- === Highlight text on yank ===
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight selection on yank",
  group = augroup("TextYankHighlight"),
  callback = function()
    vim.highlight.on_yank({ higroup = "Search", timeout = 200 })
  end,
})

-- === Open help pages in vertical split on the right ===
vim.api.nvim_create_autocmd("FileType", {
  pattern = "help",
  desc = "Open help pages vertically on the right",
  group = augroup("HelpPagesSplitVertically"),
  callback = function()
    vim.cmd("wincmd L")
  end,
  -- FIX: Help pages close instantly
})

-- === Show absolute line numbers in insert mode ===
local relnum_augroup = augroup("InsertAbsoluteLineNumbers")
vim.api.nvim_create_autocmd("InsertEnter", {
  desc = "Absolute line numbers in insert mode",
  group = relnum_augroup,
  callback = function()
    if vim.wo.number then
      vim.wo.relativenumber = false
    end
  end,
})
vim.api.nvim_create_autocmd("InsertLeave", {
  desc = "Relative line numbers in normal mode",
  group = relnum_augroup,
  callback = function()
    if vim.wo.number then
      vim.wo.relativenumber = true
    end
  end,
})

-- === Open greeter when all buffers are closed ===
local greeter_augroup = augroup("EmptyTabGreeter")

vim.opt.eventignore:append("BufDelete")
vim.api.nvim_create_autocmd("UIEnter", {
  group = greeter_augroup,
  callback = function()
    vim.opt.eventignore:remove("BufDelete")
  end,
})

vim.api.nvim_create_autocmd("User", {
  pattern = "PersistenceLoadPre",
  group = greeter_augroup,
  callback = function()
    vim.opt.eventignore:append("BufDelete")
  end,
})
vim.api.nvim_create_autocmd("User", {
  pattern = "PersistenceLoadPost",
  group = greeter_augroup,
  callback = function()
    vim.schedule(function()
      vim.opt.eventignore:remove("BufDelete")
    end)
  end,
})

vim.api.nvim_create_autocmd("BufDelete", {
  group = greeter_augroup,
  callback = function(ev)
    vim.opt.eventignore:append("BufDelete")
    local closed = ev.buf
    local focused = vim.api.nvim_get_current_buf()
    local focused_empty = vim.api.nvim_buf_get_name(focused) == ""

    vim.schedule(function()
      local bufs = 0
      for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
        if vim.bo[bufnr].buflisted and bufnr ~= focused then
          bufs = bufs + 1
        end
      end

      if bufs == 0 and focused_empty or closed == focused then
        vim.cmd("Alpha")
        if vim.api.nvim_buf_is_valid(focused) then
          vim.api.nvim_buf_delete(focused, {})
        end
      end
      vim.opt.eventignore:remove("BufDelete")
    end)
  end,
})
