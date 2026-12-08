local util = require 'archaengel.lsp.util'
local custom_attach = util.custom_attach
local capabilities = util.make_capabilities_with_cmp()

local prettier = {
    formatCommand = "prettierd ${INPUT}",
    formatStdin = true
}

local mypy = {
    lintCommand = "mypy --show-column-numbers",
    lintFormats = { "%f:%l:%c: %trror: %m", "%f:%l:%c: %tarning: %m", "%f:%l:%c: %tote: %m" }
}

local ruff = {
    formatCommand = "ruff format --stdin-filename ${INPUT}",
    formatStdin = true
}

local nixfmt = {
    formatCommand = "nixfmt",
    formatStdin = true
}

local ormolu = {
    formatCommand = "ormolu --stdin-input-file ${INPUT}",
    formatStdin = true,
}

local go = {
    lintCommand = "staticcheck ${INPUT}",
    lintFormats = { "%f:%l:%c: %m" }
}

local zig = {
    formatCommand = "zig fmt --stdin",
    formatStdin = true,
    lintCommand = "zlint --no-summary --format gh ${INPUT}",
    lintFormats = { "::%trror file=%f,line=%l,col=%c,title=%m", "::%tarning file=%f,line=%l,col=%c,title=%m" }
}

local ocaml = {
    formatCommand = "ocamlformat --name ${INPUT} -",
    formatStdin = true,
}

local languages = {
    typescript = { prettier },
    typescriptreact = { prettier },
    javascript = { prettier },
    javascriptreact = { prettier },
    graphql = { prettier },
    python = { mypy, ruff },
    nix = { nixfmt },
    haskell = { ormolu },
    go = { go },
    zig = { zig, zig },
    ocaml = { ocaml }
}

vim.lsp.config('efm', {
    capabilities = capabilities,
    init_options = { documentFormatting = true },
    on_attach = custom_attach,
    filetypes = vim.tbl_keys(languages),
    settings = { languages = languages }
})
vim.lsp.enable('efm')
