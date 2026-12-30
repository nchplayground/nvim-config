require("mason").setup()

-- Non-LSP tools (formatters). LSP servers are listed in core/lsp.lua.
require("mason-tool-installer").setup({
  ensure_installed = { "stylua", "goimports" },
})
