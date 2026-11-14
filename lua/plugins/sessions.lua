return {
  "folke/persistence.nvim",
  event = "BufReadPre", -- this will only start session saving when an actual file was opened
  config = function()
    require("persistence").setup()
    vim.opt.sessionoptions:append("globals")

    local group = vim.api.nvim_create_augroup("UserPersistence", { clear = true })

    vim.api.nvim_create_autocmd("User", {
      pattern = "PersistenceSavePre",
      group = group,
      callback = function()
        -- Close explorer before saving
        vim.cmd("silent! NvimTreeClose")
        -- Trigger bufferline to save state
        vim.api.nvim_exec_autocmds("User", { pattern = "SessionSavePre" })
        -- Trigger scope.nvim to save state
        vim.cmd("ScopeSave")
      end,
    })

    vim.api.nvim_create_autocmd("User", {
      pattern = "PersistenceLoadPost",
      group = group,
      callback = function()
        vim.cmd("ScopeLoadState")
      end,
    })
  end,
}
