local M = {}

function M.on_attach(bufnr)
  local function map(mode, lhs, rhs, desc, extra)
    vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", { buffer = bufnr, desc = desc }, extra or {}))
  end

  map("n", "K", vim.lsp.buf.hover, "Hover")
  map("n", "gd", vim.lsp.buf.definition, "Go to definition")
  -- nowait: fire immediately instead of waiting for the built-in grr/grn/gri/grt/gra
  map("n", "gr", require("modules.telescope_utils").lsp_references, "References", { nowait = true })
  map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
  map("n", "gy", vim.lsp.buf.type_definition, "Go to type definition")

  map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
  map("n", "<leader>cr", vim.lsp.buf.rename, "Rename symbol")
end

return M
