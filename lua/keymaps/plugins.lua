local M = {}

-- neo-tree: window mappings
M.neotree_window = {
  ["h"] = "close_node",
  ["l"] = "open",
}

-- blink.cmp: completion keys
M.blink = {
  preset = "none",
  ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
  ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
  ["<CR>"] = { "accept", "fallback" },
  ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
  ["<C-e>"] = { "hide", "fallback" },
  ["<C-n>"] = { "select_next", "show" },
  ["<C-p>"] = { "select_prev", "fallback" },
  ["<C-y>"] = { "select_and_accept", "fallback" },
  ["<C-b>"] = { "scroll_documentation_up", "fallback" },
  ["<C-f>"] = { "scroll_documentation_down", "fallback" },
  ["<C-k>"] = { "show_signature", "hide_signature", "fallback" },
}

-- mini.pairs: auto-close brackets and quotes.
-- Remove an entry (or set it to `false`) to stop pairing that key.
-- <BS> (delete whole pair) and <CR> (open an indented block) are registered automatically.
M.mini_pairs = {
  modes = { insert = true, command = false, terminal = false },
  mappings = {
    ["("] = { action = "open", pair = "()", neigh_pattern = "^[^\\]" },
    ["["] = { action = "open", pair = "[]", neigh_pattern = "^[^\\]" },
    ["{"] = { action = "open", pair = "{}", neigh_pattern = "^[^\\]" },

    [")"] = { action = "close", pair = "()", neigh_pattern = "^[^\\]" },
    ["]"] = { action = "close", pair = "[]", neigh_pattern = "^[^\\]" },
    ["}"] = { action = "close", pair = "{}", neigh_pattern = "^[^\\]" },

    ['"'] = { action = "closeopen", pair = '""', neigh_pattern = "^[^\\]", register = { cr = false } },
    ["'"] = { action = "closeopen", pair = "''", neigh_pattern = "^[^%a\\]", register = { cr = false } },
    ["`"] = { action = "closeopen", pair = "``", neigh_pattern = "^[^\\]", register = { cr = false } },
  },
}

-- gitsigns: buffer-local hunk mappings (called from gitsigns' on_attach)
function M.gitsigns(bufnr)
  local gs = require("gitsigns")
  local function map(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
  end

  map("n", "]h", function()
    gs.nav_hunk("next")
  end, "Next hunk")
  map("n", "[h", function()
    gs.nav_hunk("prev")
  end, "Previous hunk")
  map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
  map("n", "<leader>hb", function()
    gs.blame_line({ full = true })
  end, "Blame line")
  map("n", "<leader>hs", gs.stage_hunk, "Stage hunk")
  map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
  map("v", "<leader>hs", function()
    gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
  end, "Stage selected hunk")
  map("v", "<leader>hr", function()
    gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
  end, "Reset selected hunk")
end

return M
