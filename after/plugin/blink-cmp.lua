vim.pack.add({
  "https://github.com/saghen/blink.lib",
  "https://github.com/rafamadriz/friendly-snippets", -- provides snippets for the snippet sourc
  "https://github.com/saghen/blink.cmp",
})

local function get_mini_icon(ctx)
  if ctx.source_name == "Path" then
    local is_unknown_type =
      vim.tbl_contains({ "link", "socket", "fifo", "char", "block", "unknown" }, ctx.item.data.type)
    local icon, hl = require("mini.icons").get(
      is_unknown_type and "os" or ctx.item.data.type,
      is_unknown_type and "" or ctx.label
    )
    if icon then
      return icon, hl
    end
  end
  local icon, hl = require("mini.icons").get("lsp", ctx.kind)
  return icon, hl
end

local cmp = require("blink.cmp")
cmp.setup({
  ---@diagnostic disable: missing-fields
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
  ---@diagnostic enable: missing-fields
})

vim.api.nvim_create_autocmd("PackChanged", {
  desc = "Build blink.cmp's native library",
  group = vim.api.nvim_create_augroup("BlinkCmpBuild", { clear = true }),
  callback = function()
    cmp.build():pwait() ---@diagnostic disable-line: undefined-field
  end,
})

-- === Colors ===
local c = require("flexoki.palette").palette()
local function hl(name, val)
  vim.api.nvim_set_hl(0, name, val)
end

hl("BlinkCmpKindField", { fg = c["bl"] })
hl("BlinkCmpKindProperty", { fg = c["bl"] })
hl("BlinkCmpKindVariable", { fg = c["bl"] })
hl("BlinkCmpKindFunction", { fg = c["pu"] })
hl("BlinkCmpKindMethod", { fg = c["pu"] })
hl("BlinkCmpKindKeyword", { fg = c["ma"] })
hl("BlinkCmpKindClass", { fg = c["ye"] })
hl("BlinkCmpKindInterface", { fg = c["ye"] })
hl("BlinkCmpKindModule", { fg = c["ye"] })
hl("BlinkCmpKindUnit", { fg = c["gr"] })
hl("BlinkCmpKindValue", { fg = c["or"] })
hl("BlinkCmpKindEnum", { fg = c["ye"] })
hl("BlinkCmpKindSnippet", { fg = c["gr"] })
hl("BlinkCmpKindColor", { fg = c["re"] })
hl("BlinkCmpKindFile", { fg = c["ui-3"] })
hl("BlinkCmpKindReference", { fg = c["cy"] })
hl("BlinkCmpKindFolder", { fg = c["ye"] })
hl("BlinkCmpKindEnumMember", { fg = c["bl"] })
hl("BlinkCmpKindConstant", { fg = c["or"] })
hl("BlinkCmpKindStruct", { fg = c["ye"] })
hl("BlinkCmpKindEvent", { fg = c["ye"] })
hl("BlinkCmpKindOperator", { fg = c["cy"] })
hl("BlinkCmpKindTypeParameter", { fg = c["ye"] })
