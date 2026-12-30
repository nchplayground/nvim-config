-- Every key mapping lives in this folder:
--   init.lua     global mappings (this file)
--   lsp.lua      buffer-local LSP mappings, applied on LspAttach
--   plugins.lua  key tables handed to plugin setup (neo-tree, blink.cmp, gitsigns)
local map = vim.keymap.set
local picker = require("modules.telescope_utils")
local buffers = require("modules.buffers")

-- picker (telescope)
map("n", "<leader> ", picker.find_files, { desc = "Find files" })
map("n", "<leader>/", picker.live_grep_fixed, { desc = "Live grep" })
map("n", "<leader>bc", picker.buffers, { desc = "Choose buffer" })
map("n", "<leader>fd", picker.diagnostics, { desc = "Workspace diagnostics" })

-- buffers
map("n", "<leader>bd", buffers.delete, { desc = "Delete buffer (keep window)" })

-- file / git explorer (neo-tree)
map("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Toggle NeoTree" })
map("n", "<leader>gs", "<cmd>Neotree toggle git_status<CR>", { desc = "Toggle NeoTree git status" })

-- diagnostics + formatting
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map({ "n", "v" }, "<leader>cf", function()
  require("conform").format({ async = true, lsp_format = "never" })
end, { desc = "Format buffer" })

-- flash
map({ "n", "x", "o" }, "s", function()
  require("flash").jump()
end, { desc = "Flash jump" })
map({ "n", "x", "o" }, "S", function()
  require("flash").treesitter()
end, { desc = "Flash treesitter" })
map("o", "r", function()
  require("flash").remote()
end, { desc = "Flash remote" })
map({ "o", "x" }, "R", function()
  require("flash").treesitter_search()
end, { desc = "Flash treesitter search" })
map("c", "<C-s>", function()
  require("flash").toggle()
end, { desc = "Toggle flash search" })

-- motion
map("n", "<C-s>", "<cmd>w<cr>", { desc = "Save file" })

map("n", "gl", "$", { desc = "go to end of line" })
map("v", "gl", "$", { desc = "go to end of line" })
map("n", "gh", "_", { desc = "go to begin of line" })
map("v", "gh", "_", { desc = "go to begin of line" })

-- scrolling
map("n", "<C-d>", "<C-d>zz", {})
map("n", "<C-u>", "<C-u>zz", {})

-- window organization
map("n", "<leader>wv", "<C-w>v", { desc = "vertical split window" })
map("n", "<leader>wh", "<C-w>s", { desc = "horizontal split window" })
map("n", "<leader>wq", "<C-w>q", { desc = "close current window" })

-- cancel search highlights
map("n", "<Esc>", "<cmd>noh<CR>", { silent = true, desc = "Clear search highlight" })

-- which-key group labels
require("which-key").add({
  { "<leader>b", group = "buffer" },
  { "<leader>c", group = "code", mode = { "n", "v" } },
  { "<leader>f", group = "find" },
  { "<leader>g", group = "git" },
  { "<leader>h", group = "hunk", mode = { "n", "v" } },
  { "<leader>w", group = "window" },
})
