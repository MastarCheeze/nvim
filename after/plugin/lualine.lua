vim.pack.add({ "https://github.com/nvim-lualine/lualine.nvim" })

local c = require("flexoki.palette").palette()
local hl = {
  LuaLineNormal = { fg = c["bg"], bg = c["bl"], gui = "bold" },
  LuaLineInsert = { fg = c["bg"], bg = c["gr"], gui = "bold" },
  LuaLineVisual = { fg = c["bg"], bg = c["pu"], gui = "bold" },
  LuaLineReplace = { fg = c["bg"], bg = c["re"], gui = "bold" },
  LuaLineCommand = { fg = c["bg"], bg = c["or"], gui = "bold" },
  LuaLineBranch = { fg = c["tx"] },
  LuaLineSurfaceSecondary = { fg = c["tx-2"], bg = c["ui"] },
  LuaLineSurfaceTertiary = { fg = c["tx-2"], bg = c["bg-2"] },
  LuaLineTabActive = { fg = c["tx"], bg = c["ui-3"] },
  LuaLineTabInactive = { fg = c["tx-2"] },
  LuaLineDiffAdd = { fg = c["gr"] },
  LuaLineDiffChange = { fg = c["or"] },
  LuaLineDiffDelete = { fg = c["re"] },
}

require("lualine").setup({
  options = {
    globalstatus = true,
    section_separators = "",
    component_separators = "",
    theme = {
      normal = {
        a = hl.LuaLineNormal,
        b = hl.LuaLineSurfaceSecondary,
        c = hl.LuaLineSurfaceTertiary,
      },
      insert = { a = hl.LuaLineInsert },
      visual = { a = hl.LuaLineVisual },
      replace = { a = hl.LuaLineReplace },
      command = { a = hl.LuaLineCommand },
    },
  },

  sections = {
    lualine_b = {
      {
        "branch",
        icon = "󰘬",
        color = hl.LuaLineBranch,
      },
      {
        "diff",
        diff_color = {
          added = hl.LuaLineDiffAdd,
          modified = hl.LuaLineDiffChange,
          removed = hl.LuaLineDiffDelete,
        },
      },
      "diagnostics",
    },
    lualine_c = {
      {
        "filename",
        path = 1,
        symbols = {
          modified = "●",
          readonly = " ",
        },
        fmt = function(s)
          if vim.bo.filetype == "NvimTree" then
            return vim.fn.fnamemodify(vim.fn.getcwd(), ":~")
          elseif vim.bo.filetype == "alpha" then
            return
          end
          return s
        end,
      },
    },
    lualine_x = {
      {
        "encoding",
        cond = function()
          return vim.bo.filetype ~= "NvimTree" and vim.bo.filetype ~= "alpha"
        end,
      },
      {
        "fileformat",
        cond = function()
          return vim.bo.filetype ~= "NvimTree" and vim.bo.filetype ~= "alpha"
        end,
      },
      {
        "filetype",
        cond = function()
          return vim.bo.filetype ~= "NvimTree" and vim.bo.filetype ~= "alpha"
        end,
      },
      "lsp_status",
      {
        function()
          return "󰉥 "
        end,
        cond = function()
          return vim.g.disable_autoformat or vim.b.disable_autoformat
        end,
        on_click = function()
          vim.cmd("FormatEnable")
        end,
      },
    },
    lualine_y = {
      {
        "tabs",
        show_modified_status = false,
        cond = function()
          return #vim.api.nvim_list_tabpages() > 1
        end,
        component_separators = { left = "", right = "" },
        tabs_color = {
          active = hl.LuaLineTabActive,
          inactive = hl.LuaLineTabInactive,
        },
      },
    },
    lualine_z = {
      "location",
    },
  },
})
