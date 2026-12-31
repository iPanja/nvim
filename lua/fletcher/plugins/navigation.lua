local workspace = require("fletcher.config.workspace")
local search = { cwd = workspace.root, hidden = true, exclude = { ".git" } }
local explorer = { cwd = workspace.start, hidden = true, exclude = { ".git" } }

-- Color only the filename. Keep the theme's folder, icon and Git status colors.
function explorer.format(item, picker)
	local parts = Snacks.picker.format.file(item, picker)
	if not item.dir then
		for _, part in ipairs(parts) do
			if part.field == "file" then
				part[2] = "FletcherExplorerFile"
			end
		end
	end
	return parts
end

-- In-tree filtering requires fd. The regular file picker can also use rg.
if vim.fn.executable("fd") == 0 and vim.fn.executable("fdfind") == 0 then
	explorer.win = { list = { keys = { ["/"] = "picker_files" } } }
end

require("snacks").setup({
	explorer = { enabled = true },
	picker = {
		enabled = true,
		win = { preview = { wo = { foldenable = false } } },
		sources = {
			explorer = explorer,
			files = search,
			grep = search,
			grep_word = search,
			diagnostics = { cwd = workspace.root, filter = { cwd = true } },
			recent = { cwd = workspace.root, filter = { cwd = true } },
		},
	},
})

vim.api.nvim_create_autocmd("VimEnter", {
	once = true,
	callback = function()
		if vim.fn.argc() == 0 and vim.fn.bufname() == "" and not vim.bo.modified
			and vim.bo.buftype == "" and #vim.api.nvim_list_uis() > 0 then
			Snacks.explorer()
		end
	end,
})

local function pick(key, source, desc)
	vim.keymap.set("n", "<leader>" .. key, function()
		Snacks.picker[source]()
	end, { desc = desc })
end

pick("e", "explorer", "Toggle explorer")
pick("ff", "files", "Find files")
pick("fg", "grep", "Grep project")
pick("fw", "grep_word", "Find word under cursor")
pick("fb", "buffers", "Find open buffers")
pick("fr", "recent", "Recent project files")
pick("fl", "lines", "Find lines in buffer")
pick("fs", "treesitter", "Find symbols in buffer")
pick("fp", "resume", "Resume previous search")
