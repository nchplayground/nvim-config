local opt = vim.opt

opt.clipboard = "unnamedplus"
opt.expandtab = true
opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 2
opt.number = true
opt.relativenumber = true
opt.ignorecase = true
opt.smartcase = true
opt.smartindent = true
opt.wrap = false
opt.termguicolors = true
opt.linebreak = true
opt.list = true
opt.scrolloff = 8
-- get rid of this line after install lualine
opt.showmode = true
opt.updatetime = 200
opt.smoothscroll = true
-- two columns so git signs and diagnostic signs can sit side by side
opt.signcolumn = "yes:2"
