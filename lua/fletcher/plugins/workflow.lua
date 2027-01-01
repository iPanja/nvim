local root = require("fletcher.config.workspace").root
local function bind(keys, action, desc)
	vim.keymap.set("n", "<leader>" .. keys, action, { desc = desc })
end

bind("qo", "<cmd>copen<cr>", "Open quickfix")
bind("qc", "<cmd>cclose<cr>", "Close quickfix")
bind("qj", "<cmd>cnext<cr>", "Next quickfix entry")
bind("qk", "<cmd>cprevious<cr>", "Previous quickfix entry")
bind("qf", function()
	Snacks.picker.qflist()
end, "Find quickfix entry")
bind("qp", function()
	local items = {}
	for _, line in ipairs(vim.fn.getreg("+", 1, true)) do
		local path, row, rest = vim.trim(line):match("^(.-):(%d+):(.*)$")
		if path then
			local col, message = rest:match("^(%d+):(.*)$")
			if not vim.startswith(path, "/") and not path:match("^%a:[/\\]") and not vim.startswith(path, [[\\]]) then
				path = vim.fs.joinpath(root, path)
			end
			table.insert(
				items,
				{ filename = path, lnum = tonumber(row), col = tonumber(col) or 1, text = vim.trim(message or rest) }
			)
		end
	end
	if #items == 0 then
		return vim.notify("Copy lines like path:line:column: message", vim.log.levels.WARN)
	end
	vim.fn.setqflist({}, " ", { title = "Clipboard", items = items })
	vim.cmd.copen()
end, "Import clipboard locations")

-- Match existing test siblings across source and test directories.
bind("ft", function()
	local stem = vim.fn.expand("%:t:r")
	if stem == "" or vim.bo.buftype ~= "" then
		return vim.notify("Open a source or test file first")
	end
	local base = stem:gsub("^test_", ""):gsub("[_.]test$", ""):gsub("%.spec$", ""):gsub("_spec$", "")
	local names = {}
	if base ~= stem then
		names[base] = true
	else
		for _, name in ipairs({ "test_" .. base, base .. "_test", base .. ".test", base .. ".spec", base .. "_spec" }) do
			names[name] = true
		end
		-- Rust integration tests often share the source filename.
		if vim.bo.filetype == "rust" then
			names[base] = true
		end
	end
	local current = vim.api.nvim_buf_get_name(0)
	Snacks.picker.files({
		title = "Source and tests",
		cwd = root,
		filter = {
			filter = function(item)
				local candidate = vim.fs.basename(item.file):gsub("%.[^.]*$", "")
				return names[candidate] == true and vim.fs.joinpath(root, item.file) ~= current
			end,
		},
	})
end, "Find matching test or source")

-- Keep executable session files out of the checkout.
local dir = vim.fs.joinpath(vim.fn.stdpath("state"), "sessions")
local session = vim.fs.joinpath(dir, vim.fn.sha256(root) .. ".vim")
bind("ss", function()
	vim.fn.mkdir(dir, "p", 448)
	local previous = vim.o.sessionoptions
	vim.o.sessionoptions = "tabpages,winsize,folds,skiprtp"
	local ok, err = pcall(vim.cmd.mksession, { args = { vim.fn.fnameescape(session) }, bang = true })
	vim.o.sessionoptions = previous
	if not ok then
		return vim.notify(tostring(err), vim.log.levels.ERROR)
	end
	vim.notify("Saved layout for " .. root)
end, "Save worktree layout")

bind("sr", function()
	if vim.fn.filereadable(session) == 0 then
		return vim.notify("No saved layout for " .. root)
	end
	if #vim.fn.getbufinfo({ bufmodified = 1 }) > 0 then
		return vim.notify("Resolve unsaved edits before restoring", vim.log.levels.WARN)
	end
	if vim.fn.confirm("Replace current layout with saved layout for " .. root .. "?", "&No\n&Yes", 1) == 2 then
		vim.cmd.source(vim.fn.fnameescape(session))
	end
end, "Restore worktree layout")
