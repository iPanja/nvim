local root = require("fletcher.config.workspace").root
local map = vim.keymap.set

local function git(...)
	local result = vim.system({ "git", "-C", root, ... }, { text = true }):wait()
	return result.code == 0 and vim.trim(result.stdout) or nil
end

local function review(scope)
	if not git("rev-parse", "--is-inside-work-tree") then
		return vim.notify("Open a Git worktree to review changes")
	end
	if not git("rev-parse", "--verify", "HEAD") then
		vim.notify("Review needs a first commit. Showing Git status instead.")
		return Snacks.picker.git_status({ cwd = root })
	end
	local base = git("symbolic-ref", "--short", "refs/remotes/origin/HEAD")
	local function open(ref)
		require("diffs-review").open({
			repo = root,
			base = ref,
			target = scope == "branch" and "HEAD" or nil,
		})
	end
	if scope == "local" then
		open("HEAD")
	elseif scope == "branch" or scope == "choose" then
		vim.ui.input({ prompt = "Review base: ", default = base or "" }, function(ref)
			if ref and ref ~= "" then
				open(ref)
			end
		end)
	else
		if not base then
			vim.notify("Showing local changes. Use Space gc to choose a base.")
		end
		open(base or "HEAD")
	end
end

map("n", "<leader>gg", function()
	review("all")
end, { desc = "Review all changes" })
map("n", "<leader>gl", function()
	review("local")
end, { desc = "Review local changes" })
map("n", "<leader>gb", function()
	review("branch")
end, { desc = "Review committed branch changes" })
map("n", "<leader>gc", function()
	review("choose")
end, { desc = "Choose review base" })

-- Use the review's parsed hunks so headers, context, and line-number rails
-- never become search hits or get mistaken for source locations.
local function hunks()
	return require("diffs-collection.lists").generated_hunks(vim.api.nvim_get_current_buf())
end

local function changed_lines()
	local items = {}
	local buf = vim.api.nvim_get_current_buf()
	for _, hunk in ipairs(hunks()) do
		for _, line in ipairs(hunk.lines) do
			if line.kind == "add" or line.kind == "delete" then
				table.insert(items, { text = line.text, pos = { line.lnum, 0 }, buf = buf, preview_title = line.file })
			end
		end
	end
	Snacks.picker({
		title = "Changed lines",
		items = items,
		format = "text",
		preview = "file",
		main = { current = true },
	})
end

vim.api.nvim_create_autocmd("BufWinEnter", {
	group = vim.api.nvim_create_augroup("FletcherReview", { clear = true }),
	callback = function(ev)
		if not vim.b[ev.buf].diffs_review or vim.bo[ev.buf].filetype ~= "diff" then
			return
		end
		vim.wo.foldmethod = "expr"
		local text = "strpart(getline(v:lnum), get(b:, 'diffs_rail_width', 0))"
		vim.wo.foldexpr = text .. " =~# '^diff --git ' ? '>1' : " .. text .. " =~# '^# ' ? 0 : '='"
		vim.wo.foldlevel = 1
		map("n", "<leader>gj", "]c", { buffer = ev.buf, remap = true, desc = "Next diff hunk" })
		map("n", "<leader>gk", "[c", { buffer = ev.buf, remap = true, desc = "Previous diff hunk" })
		map("n", "<leader>gs", changed_lines, { buffer = ev.buf, desc = "Search changed lines" })
		map("n", "<leader>gf", function()
			Snacks.picker.qflist({ main = { current = true } })
		end, { buffer = ev.buf, desc = "Find changed files" })
	end,
})

local function reference(path_only)
	local first, last = vim.fn.line("."), vim.fn.line(".")
	if vim.fn.mode() == "V" or vim.fn.mode() == "v" then
		local anchor = vim.fn.line("v")
		first, last = math.min(anchor, first), math.max(anchor, last)
		vim.cmd.normal({ args = { vim.keycode("<Esc>") }, bang = true })
	end
	local path
	local suffix = ""
	if vim.b.diffs_review then
		local model = require("diffs-collection.hunks")
		local parsed = hunks()
		local a, b = model.line_at(parsed, first), model.line_at(parsed, last)
		local left, right = model.source_position_for(a), model.source_position_for(b)
		if not left or not right or a.hunk_index ~= b.hunk_index or left.side ~= right.side then
			return vim.notify("Select source lines on one side of a single review hunk")
		end
		path, first, last = a.file, left.lnum, right.lnum
		local section = parsed[a.hunk_index].section_label
		if left.side == "left" then
			suffix = " (old)"
		end
		if section then
			suffix = suffix .. " [" .. section .. "]"
		end
	elseif vim.bo.buftype == "" and vim.api.nvim_buf_get_name(0) ~= "" then
		path = vim.fs.relpath(root, vim.api.nvim_buf_get_name(0))
	end
	if not path then
		return vim.notify("Choose a file in this workspace")
	end
	if path_only then
		return path
	end
	return path .. ":" .. first .. (last > first and "-" .. last or "") .. suffix
end

local function copy(text)
	if text then
		vim.fn.setreg("+", text)
		vim.notify("Copied to clipboard")
	end
end
map("n", "<leader>ap", function()
	copy(reference(true))
end, { desc = "Copy relative path" })
map({ "n", "x" }, "<leader>al", function()
	copy(reference())
end, { desc = "Copy line reference" })

-- Keep feedback editable in a single unsaved Markdown buffer per instance.
local notes
local function show_notes()
	if not notes or not vim.api.nvim_buf_is_valid(notes) then
		notes = vim.api.nvim_create_buf(false, true)
		vim.bo[notes].filetype = "markdown"
		vim.keymap.set("n", "q", "<cmd>hide<cr>", { buffer = notes, desc = "Hide notes" })
	end
	local win = vim.fn.bufwinid(notes)
	if win == -1 then
		vim.cmd("botright 10split")
		vim.api.nvim_win_set_buf(0, notes)
	else
		vim.api.nvim_set_current_win(win)
	end
end

map({ "n", "x" }, "<leader>aa", function()
	local ref = reference()
	if not ref then
		return
	end
	show_notes()
	local start = vim.api.nvim_buf_line_count(notes)
	if start == 1 and vim.fn.getline(1) == "" then
		start = 0
	end
	vim.api.nvim_buf_set_lines(notes, start, -1, false, { "- `" .. ref .. "` " })
	vim.api.nvim_win_set_cursor(0, { start + 1, 0 })
	vim.cmd("startinsert!")
end, { desc = "Add review comment" })
map("n", "<leader>an", show_notes, { desc = "Edit review notes" })
map("n", "<leader>ay", function()
	if notes and vim.api.nvim_buf_is_valid(notes) then
		copy(table.concat(vim.api.nvim_buf_get_lines(notes, 0, -1, false), "\n"))
	else
		vim.notify("No review notes yet")
	end
end, { desc = "Copy review notes" })
