local M = {}

-- Fuzzy find files from the current working directory, including dotfiles
-- (but not .git) and respecting .gitignore.
function M.find_files()
  require("telescope.builtin").find_files({
    cwd = vim.uv.cwd(),
    hidden = true,
    find_command = { "rg", "--files", "--color=never", "--hidden", "--glob", "!**/.git/*" },
  })
end

-- All listed buffers, most recently used first. The current buffer (%) and the previous one (#)
-- are on top with the previous one preselected, so <leader>bc <CR> jumps back like :b#.
function M.buffers()
  require("telescope.builtin").buffers({
    sort_mru = true,
    sort_lastused = true,
  })
end

function M.lsp_references()
  require("telescope.builtin").lsp_references({
    include_declaration = false,
    show_line = false,
  })
end

function M.diagnostics()
  require("telescope.builtin").diagnostics()
end

function M.live_grep_fixed()
  require("telescope.builtin").live_grep({
    vimgrep_arguments = {
      "rg",
      "--color=never",
      "--no-heading",
      "--with-filename",
      "--line-number",
      "--column",
      "--smart-case",
      "--fixed-strings",
    },
  })
end

return M
