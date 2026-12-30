local M = {}

-- Prefer the alternate buffer (the one you were in before, like :b#),
-- then the most recently used listed buffer.
local function pick_replacement(bufnr)
	if bufnr == vim.api.nvim_get_current_buf() then
		local alt = vim.fn.bufnr("#")
		if alt > 0 and alt ~= bufnr and vim.fn.buflisted(alt) == 1 then
			return alt
		end
	end

	local listed = vim.tbl_filter(function(info)
		return info.bufnr ~= bufnr
	end, vim.fn.getbufinfo({ buflisted = 1 }))

	table.sort(listed, function(a, b)
		if a.lastused ~= b.lastused then
			return a.lastused > b.lastused
		end
		return a.bufnr > b.bufnr
	end)

	return listed[1] and listed[1].bufnr or nil
end

local function is_blank(bufnr)
	return vim.api.nvim_buf_get_name(bufnr) == ""
		and vim.api.nvim_buf_line_count(bufnr) == 1
		and vim.api.nvim_buf_get_lines(bufnr, 0, 1, false)[1] == ""
end

-- Delete a buffer but keep every window that was showing it: each window falls back
-- to the most recently used listed buffer (or an empty one if there is none).
function M.delete(bufnr)
	bufnr = (bufnr == nil or bufnr == 0) and vim.api.nvim_get_current_buf() or bufnr

	-- special buffers (help, quickfix, neo-tree, ...): plain :bdelete is the right behaviour
	local buftype = vim.bo[bufnr].buftype
	if buftype ~= "" and buftype ~= "terminal" then
		pcall(vim.cmd.bdelete, bufnr)
		return
	end

	if vim.bo[bufnr].modified then
		local name = vim.api.nvim_buf_get_name(bufnr)
		local choice =
			vim.fn.confirm(("Save changes to %q?"):format(name ~= "" and name or "[No Name]"), "&Yes\n&No\n&Cancel", 3)
		if choice == 1 then
			local ok, err = pcall(vim.api.nvim_buf_call, bufnr, function()
				vim.cmd.write()
			end)
			if not ok then
				vim.notify(tostring(err), vim.log.levels.ERROR)
				return
			end
		elseif choice ~= 2 then
			return
		end
	end

	local replacement = pick_replacement(bufnr)
	if not replacement and is_blank(bufnr) then
		return
	end
	replacement = replacement or vim.api.nvim_create_buf(true, false)

	for _, win in ipairs(vim.fn.win_findbuf(bufnr)) do
		vim.api.nvim_win_set_buf(win, replacement)
	end

	-- force covers "No" on the save prompt and terminal buffers; everything else is already clean
	vim.api.nvim_buf_delete(bufnr, { force = vim.bo[bufnr].modified or buftype == "terminal" })
end

-- Remove an empty unnamed buffer (e.g. the [No Name] one nvim starts with) once no window shows it,
-- so it does not clutter <leader>bc or get visited by [b / ]b. Never removes the last listed buffer.
function M.drop_blank(bufnr)
	if
		not vim.api.nvim_buf_is_valid(bufnr)
		or not vim.bo[bufnr].buflisted
		or vim.bo[bufnr].buftype ~= ""
		or vim.bo[bufnr].modified
		or not is_blank(bufnr)
		or #vim.fn.win_findbuf(bufnr) > 0
	then
		return
	end

	local others = vim.tbl_filter(function(info)
		return info.bufnr ~= bufnr
	end, vim.fn.getbufinfo({ buflisted = 1 }))
	if #others == 0 then
		return
	end

	pcall(vim.api.nvim_buf_delete, bufnr, {})
end

return M
