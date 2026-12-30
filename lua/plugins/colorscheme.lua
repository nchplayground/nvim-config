require("catppuccin").setup({
  flavour = "frappe",
  integrations = {
    blink_cmp = true,
    flash = true,
    gitsigns = true,
    mason = true,
    native_lsp = { enabled = true },
    neotree = true,
    telescope = { enabled = true },
    treesitter = true,
    which_key = true,
  },
})

vim.cmd.colorscheme("catppuccin-frappe")
