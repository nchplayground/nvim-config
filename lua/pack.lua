-- The single list of plugins. Add a plugin here, then give it a file in lua/plugins/.
local gh = function(repo)
  return "https://github.com/" .. repo
end

-- Build hooks. Must be registered before vim.pack.add so they also run on first install.
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if kind ~= "install" and kind ~= "update" then
      return
    end

    if name == "telescope-fzf-native.nvim" then
      vim.system({ "make" }, { cwd = ev.data.path }):wait()
    elseif name == "nvim-treesitter" and kind == "update" then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      pcall(function()
        require("nvim-treesitter").update()
      end)
    end
  end,
})

vim.pack.add({
  -- theme
  { src = gh("catppuccin/nvim"), name = "catppuccin" },

  -- shared libraries
  gh("nvim-lua/plenary.nvim"),
  gh("nvim-tree/nvim-web-devicons"),
  gh("MunifTanjim/nui.nvim"),

  -- explorer
  { src = gh("nvim-neo-tree/neo-tree.nvim"), version = "v3.x" },

  -- picker
  gh("nvim-telescope/telescope.nvim"),
  gh("nvim-telescope/telescope-fzf-native.nvim"),
  gh("nvim-telescope/telescope-ui-select.nvim"),

  -- git
  gh("lewis6991/gitsigns.nvim"),

  -- lsp
  gh("neovim/nvim-lspconfig"),
  gh("mason-org/mason.nvim"),
  gh("mason-org/mason-lspconfig.nvim"),
  gh("WhoIsSethDaniel/mason-tool-installer.nvim"),
  gh("folke/lazydev.nvim"),

  -- completion + snippets
  { src = gh("saghen/blink.cmp"), version = vim.version.range("1.*") },
  gh("rafamadriz/friendly-snippets"),

  -- editing
  gh("nvim-mini/mini.pairs"),
  gh("folke/flash.nvim"),
  gh("folke/which-key.nvim"),
  gh("stevearc/conform.nvim"),

  -- ui / syntax
  gh("nvim-lualine/lualine.nvim"),
  { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
}, { confirm = false })
