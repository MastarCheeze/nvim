local function get_mini_icon(ctx)
  if ctx.source_name == "Path" then
    local is_unknown_type =
      vim.tbl_contains({ "link", "socket", "fifo", "char", "block", "unknown" }, ctx.item.data.type)
    local mini_icon, mini_hl, _ =
      require("mini.icons").get(is_unknown_type and "os" or ctx.item.data.type, is_unknown_type and "" or ctx.label)
    if mini_icon then
      return mini_icon, mini_hl
    end
  end
  local mini_icon, mini_hl, _ = require("mini.icons").get("lsp", ctx.kind)
  return mini_icon, mini_hl
end

return {
  {
    "saghen/blink.cmp",
    dependencies = {
      "saghen/blink.lib",
      "rafamadriz/friendly-snippets", -- provides snippets for the snippet sourc
      "echasnovski/mini.icons", -- LSP kind glyphs
    },
    event = { "InsertEnter", "CmdlineEnter" },
    build = function()
      -- build the fuzzy matcher
      require("blink.cmp").build():pwait()
    end,

    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    ---@diagnostic disable: missing-fields
    opts = {
      keymap = { preset = "default" },
      appearance = { nerd_font_variant = "normal" },
      completion = {
        documentation = { auto_show = false }, -- only show the documentation popup when manually triggered
        menu = {
          draw = {
            components = {
              kind_icon = {
                text = function(ctx)
                  local icon, _ = get_mini_icon(ctx)
                  return icon
                end,
                highlight = function(ctx)
                  local _, hl = get_mini_icon(ctx)
                  return hl
                end,
              },
              kind = {
                highlight = function(ctx)
                  local _, hl = get_mini_icon(ctx)
                  return hl
                end,
              },
            },
          },
        },
      },
      signature = { enabled = true },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
        per_filetype = {
          lua = { inherit_defaults = true, "lazydev" },
        },
        providers = {
          lazydev = {
            name = "LazyDev",
            module = "lazydev.integrations.blink",
            -- make lazydev completions top priority (see `:h blink.cmp`)
            score_offset = 100,
          },
        },
      },
    },
    ---@diagnostic enable: missing-fields
  },
}
