local M = {}
local start = vim.fn.getcwd()
local first = vim.fn.argv(0)
if first ~= "" and first ~= "-" then
	local path = vim.fn.fnamemodify(first, ":p")
	start = vim.fn.isdirectory(path) == 1 and path or vim.fs.dirname(path)
end
M.start = vim.fs.normalize(start)
M.root = vim.fs.root(M.start, ".git") or M.start

-- Keep Neovim's conflict prompt for modified buffers.
vim.opt.autoread = true
local group = vim.api.nvim_create_augroup("FletcherRefresh", { clear = true })
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
	group = group,
	callback = function()
		vim.cmd.checktime()
	end,
})

-- Focus events can be missing, and 0.12 doesn't watch files while idle.
-- Check only clean files in visible panes, leaving conflict prompts to Neovim.
local refresh_timer = vim.fn.timer_start(1000, function()
	if vim.api.nvim_get_mode().mode ~= "n" or vim.fn.getcmdwintype() ~= "" then
		return
	end
	for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
		local buf = vim.api.nvim_win_get_buf(win)
		if vim.bo[buf].buftype == "" and not vim.bo[buf].modified and vim.api.nvim_buf_get_name(buf) ~= "" then
			vim.cmd("checktime " .. buf)
		end
	end
end, { ["repeat"] = -1 })
vim.api.nvim_create_autocmd("VimLeavePre", {
	group = group,
	callback = function()
		vim.fn.timer_stop(refresh_timer)
	end,
})

vim.keymap.set("n", "<leader>r", "<cmd>checktime<cr>", { desc = "Refresh files from disk" })

-- A deleted file may have been moved by the agent. Don't recreate it by accident.
vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
	group = group,
	callback = function(ev)
		vim.b[ev.buf].saved_path = ev.match
	end,
})
vim.api.nvim_create_autocmd("BufWritePre", {
	group = group,
	callback = function(ev)
		if vim.b[ev.buf].saved_path == ev.match and not vim.uv.fs_stat(ev.match) then
			if vim.fn.confirm("Recreate missing file " .. ev.match .. "?", "&No\n&Yes", 1) ~= 2 then
				error("Write cancelled", 0)
			end
		end
	end,
})

-- Compare an unsaved buffer with the file on disk without writing either.
vim.api.nvim_create_user_command("DiffOrig", function()
	if vim.fn.filereadable(vim.api.nvim_buf_get_name(0)) == 0 then
		return vim.notify("No file on disk to compare", vim.log.levels.WARN)
	end
	local ft = vim.bo.filetype
	vim.cmd("vertical new | setlocal buftype=nofile bufhidden=wipe noswapfile | read ++edit # | 0delete _")
	vim.bo.filetype = ft
	vim.bo.modifiable = false
	vim.cmd("diffthis | wincmd p | diffthis")
end, { desc = "Compare with the file on disk" })

return M
