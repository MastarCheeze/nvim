vim.pack.add({ "https://github.com/folke/persistence.nvim" })

require("persistence").setup()
vim.opt.sessionoptions:append("globals")

local group = vim.api.nvim_create_augroup("UserPersistence", { clear = true })

vim.api.nvim_create_autocmd("User", {
  pattern = "PersistenceSavePre",
  group = group,
  callback = function()
    -- Close explorer before saving
    vim.cmd("silent! NvimTreeClose")
  end,
})
