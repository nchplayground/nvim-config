require("gitsigns").setup({
  on_attach = function(bufnr)
    require("keymaps.plugins").gitsigns(bufnr)
  end,
})
