vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

require("conform").setup({
  format_on_save = function(bufnr)
    -- Disable with a global or buffer-local variable
    if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
      return
    end
    return { timeout_ms = 500, lsp_format = "fallback" }
  end,
  default_format_opts = { lsp_format = "fallback" },

  -- Some predefined formatter mappings so I don't have to edit this manually when I install one
  formatters_by_ft = {
    -- === Scripting ===
    lua = { "stylua" },
    python = { "ruff_organize_imports", "ruff_fix", "ruff_format" },
    sh = { "shfmt" },
    bash = { "shfmt" },
    zsh = { "shfmt" },
    fish = { "fish_indent" },
    ruby = { "rubocop" }, -- alts: rubyfmt, rufo, standardrb
    php = { "php_cs_fixer" }, -- alts: pint, phpcbf, pretty-php
    perl = { "perltidy" },
    r = { "styler" }, -- alt: air
    julia = { "runic" },
    elixir = { "mix" },
    eelixir = { "mix" },
    heex = { "mix" },
    erlang = { "erlfmt" }, -- alt: efmt
    haskell = { "ormolu" }, -- alts: fourmolu, stylish-haskell
    ocaml = { "ocamlformat" },
    ocamlinterface = { "ocamlformat" },
    clojure = { "cljfmt" }, -- alt: zprint
    racket = { "racketfmt" },
    scheme = { "racketfmt" },
    fennel = { "fnlfmt" },

    -- === Compiled ===
    c = { "clang-format" }, -- alts: astyle, uncrustify
    cpp = { "clang-format" },
    cs = { "csharpier" },
    fsharp = { "fantomas" },
    java = { "google-java-format" }, -- alt: palantir-java-format
    kotlin = { "ktfmt" }, -- alt: ktlint
    scala = { "scalafmt" },
    dart = { "dart_format" },
    swift = { "swiftformat" }, -- alt: swift (Swift 6+ native)
    go = { "goimports" }, -- formats + fixes imports (gofmt would be redundant)
    rust = { "rustfmt" }, -- from rustup, not Mason
    zig = { "zigfmt" },
    nim = { "nimpretty" }, -- alt: nph
    d = { "dfmt" },
    gleam = { "gleam" },
    odin = { "odinfmt" },
    crystal = { "crystal" },

    -- === Web ===
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
    vue = { "prettier" },
    svelte = { "prettier" }, -- needs prettier-plugin-svelte locally
    astro = { "prettier" }, -- needs prettier-plugin-astro locally
    css = { "prettier" },
    scss = { "prettier" },
    less = { "prettier" },
    html = { "prettier" }, -- alt: superhtml
    handlebars = { "prettier" },
    graphql = { "prettier" },
    json = { "prettier" },
    jsonc = { "prettier" },
    yaml = { "yamlfmt" }, -- alts: yamlfix, prettier
    ["yaml.ansible"] = { "ansible-lint" },
    toml = { "taplo" }, -- alt: tombi
    xml = { "xmllint" }, -- alts: xmlformatter, xmlstarlet
    markdown = { "prettier" }, -- alts: mdformat, rumdl
    org = { "cbfmt" },

    -- === Templates ===
    htmldjango = { "djlint" }, -- also covers jinja if your ft is that
    eruby = { "erb_format" }, -- alt: htmlbeautifier
    blade = { "blade-formatter" },
    templ = { "templ" },
    twig = { "twig-cs-fixer" },

    -- === Config / infra ===
    dockerfile = { "dockerfmt" },
    nix = { "nixfmt" }, -- alt: alejandra
    terraform = { "terraform_fmt" },
    hcl = { "hcl" },
    proto = { "buf" },
    cmake = { "gersemi" }, -- alt: cmake_format
    meson = { "meson" },
    make = { "bake" },
    just = { "just" },
    bzl = { "buildifier" },
    nginx = { "nginxfmt" },
    sql = { "sqlfluff" }, -- alts: sqlfmt, pg_format
    jsonnet = { "jsonnetfmt" },
    cue = { "cue_fmt" },
    nickel = { "nickel" },
    pkl = { "pkl" },
    kcl = { "kcl" },
    kdl = { "kdlfmt" },

    -- === Prose ===
    tex = { "latexindent" }, -- alt: tex-fmt
    bib = { "bibtex-tidy" },
    typst = { "typstyle" }, -- alt: prettypst
    rst = { "rstfmt" },

    -- === Catch-alls ===
    ["_"] = { "trim_whitespace" },
  },
})

vim.api.nvim_create_user_command("FormatDisable", function(args)
  if args.bang then
    -- FormatDisable! will disable formatting just for this buffer
    vim.b.disable_autoformat = true
  else
    vim.g.disable_autoformat = true
  end
end, {
  desc = "Disable format on save",
  bang = true,
})
vim.api.nvim_create_user_command("FormatEnable", function()
  vim.b.disable_autoformat = false
  vim.g.disable_autoformat = false
end, {
  desc = "Enable format on save",
})
