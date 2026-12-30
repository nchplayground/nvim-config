-- Language servers. Add a server here: it is installed by Mason and enabled natively.
-- Server names are nvim-lspconfig names; the table value overrides its default config.
local servers = {
  lua_ls = {
    settings = {
      Lua = {
        runtime = { version = "LuaJIT" },
        workspace = { checkThirdParty = false },
        telemetry = { enable = false },
      },
    },
  },
  gopls = {},
  terraformls = {},
  rust_analyzer = {},
}

require("mason-lspconfig").setup({
  ensure_installed = vim.tbl_keys(servers),
  automatic_enable = false,
})

for name, config in pairs(servers) do
  vim.lsp.config(name, config)
  vim.lsp.enable(name)
end

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
  callback = function(ev)
    require("keymaps.lsp").on_attach(ev.buf)
  end,
})
