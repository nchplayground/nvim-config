-- Loads every plugin setup file. One broken plugin will not stop the rest.
local modules = {
  "colorscheme",
  "lualine",
  "neotree",
  "telescope",
  "gitsigns",
  "mason",
  "lazydev",
  "completion",
  "pairs",
  "flash",
  "which-key",
  "conform",
  "treesitter",
}

for _, name in ipairs(modules) do
  local ok, err = pcall(require, "plugins." .. name)
  if not ok then
    vim.notify("plugins." .. name .. " failed:\n" .. tostring(err), vim.log.levels.ERROR)
  end
end
