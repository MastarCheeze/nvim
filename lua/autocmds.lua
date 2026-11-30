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
