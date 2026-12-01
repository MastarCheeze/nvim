vim.pack.add({ "https://github.com/b0o/incline.nvim" }) -- floating filename window label

require("incline").setup({
  window = {
    padding = 0,
    margin = { horizontal = 0 },
  },
  render = function(props)
    local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
    if filename == "" then
      filename = "[No Name]"
    end
    local modified = vim.bo[props.buf].modified
    local icon, hl = require("mini.icons").get("file", filename)

    return {
      icon and { " ", icon, group = hl } or "",
      " ",
      filename,
      modified and " ●" or "",
      " ",
    }
  end,
  ignore = {
    filetypes = { "NvimTree", "alpha" },
  },
})

-- === Colors ===
local c = require("flexoki.palette").palette()
local function hl(name, val)
  vim.api.nvim_set_hl(0, name, val)
end

hl("InclineNormal", { bg = c["ui"] })
hl("InclineNormalNC", { fg = c["tx-2"], bg = c["ui"] })

-- FUTURE: Restoring sessions doesn't update incline
-- Closing windows will also display incline on greeter
-- This will probably solve these when it gets merged
-- https://github.com/b0o/incline.nvim/pull/96
