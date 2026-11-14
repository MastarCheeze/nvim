-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require("lazy").setup({
  spec = { { import = "plugins" } },
  -- checker = { enabled = true }, -- automatically check for plugin updates
  change_detection = { notify = false },
  performance = {
    rtp = {
      disabled_plugins = {
        "netrw",
        "netrwPlugin",
        "netrwSettings",
        "netrwFileHandlers",
        "zip",
        "zipPlugin",
        "tar",
        "tarPlugin",
        "gzip",
        "optwin",
        "bugreport",
        "tutor",
        "logipat",
        "compiler",
        "rrhelper",
        "2html_plugin",
        "tohtml",
        "spellfile_plugin",
        "vimball",
        "vimballPlugin",
        "getscript",
        "getscriptPlugin",
      },
    },
  },
})

-- Map Esc key to quit lazy
vim.api.nvim_create_autocmd("FileType", {
  pattern = "lazy",
  group = vim.api.nvim_create_augroup("LazyUserGroup", { clear = true }),
  desc = "Quit lazy",
  callback = function()
    vim.keymap.set("n", "<Esc>", function()
      vim.api.nvim_win_close(0, false)
    end, { buffer = true, nowait = true })
  end,
})
