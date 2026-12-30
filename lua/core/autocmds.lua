local group = vim.api.nvim_create_augroup("UserAutocmds", { clear = true })

-- Drop the empty [No Name] buffer as soon as you leave it (see modules/buffers.lua).
vim.api.nvim_create_autocmd("BufHidden", {
  group = group,
  callback = function(ev)
    vim.schedule(function()
      require("modules.buffers").drop_blank(ev.buf)
    end)
  end,
})
