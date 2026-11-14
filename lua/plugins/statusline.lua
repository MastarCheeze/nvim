return {
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = {
      "kepano/flexoki-neovim",
    },

    config = function()
      local c = _G.lualine_theme
      require("lualine").setup({
        options = {
          globalstatus = true,
          section_separators = "",
          component_separators = "",
          theme = {
            normal = {
              a = c.LuaLineNormal,
              b = c.LuaLineSurfaceSecondary,
              c = c.LuaLineSurfaceTertiary,
            },
            insert = { a = c.LuaLineInsert },
            visual = { a = c.LuaLineVisual },
            replace = { a = c.LuaLineReplace },
            command = { a = c.LuaLineCommand },
          },
        },

        sections = {
          lualine_b = {
            {
              "branch",
              icon = "󰘬",
              color = c.LuaLineBranch,
            },
            {
              "diff",
              diff_color = {
                added = c.LuaLineDiffAdd,
                modified = c.LuaLineDiffChange,
                removed = c.LuaLineDiffDelete,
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
          },
          lualine_y = {
            "lsp_status",
          },
        },
      })
    end,
  },
}
