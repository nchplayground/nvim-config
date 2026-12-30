vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("core.options")
require("core.autocmds")
require("pack")
require("plugins")
require("core.diagnostics")
require("core.lsp")
require("keymaps")
