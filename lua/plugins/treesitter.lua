local ts = require("nvim-treesitter")

ts.setup({})

-- Parsers to keep installed (async; needs the tree-sitter CLI and a C compiler).
ts.install({
  "c",
  "lua",
  "vim",
  "vimdoc",
  "query",
  "javascript",
  "html",
  "go",
  "gomod",
  "rust",
  "toml",
  "markdown",
  "markdown_inline",
  "json",
  "yaml",
  "bash",
  "hcl",
  "terraform",
})

vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    local lang = vim.treesitter.language.get_lang(args.match)
    if not lang then
      return
    end
    if pcall(vim.treesitter.start, args.buf, lang) then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
