local map = vim.keymap.set

map("n", "<leader>gt", "<cmd>Git<cr>", { desc = "Git status" })
map("n", "<leader>gd", "<cmd>Gvdiffsplit<cr>", { desc = "Diff file against index" })
map("n", "<leader>gh", "<cmd>Git blame<cr>", { desc = "Show line history (blame)" })

if vim.fn.executable("gh") == 1 then
	require("octo").setup({ picker = "snacks" })
	map("n", "<leader>gp", "<cmd>Octo pr list<cr>", { desc = "List pull requests" })
	map("n", "<leader>gr", "<cmd>Octo search is:pr is:open review-requested:@me<cr>", {
		desc = "Find requested GitHub reviews",
	})
end

local root = require("fletcher.config.workspace").root
local signs = require("gitsigns")
signs.setup({
	on_attach = function(buf)
		if vim.bo[buf].buftype ~= "" then
			return false
		end
		local function hunk(key, action, desc)
			map("n", "<leader>g" .. key, action, { buffer = buf, desc = desc })
		end
		hunk("j", function()
			signs.nav_hunk("next")
		end, "Next file hunk")
		hunk("k", function()
			signs.nav_hunk("prev")
		end, "Previous file hunk")
		hunk("v", function()
			signs.preview_hunk()
		end, "Preview file hunk")
		hunk("a", function()
			signs.stage_hunk()
		end, "Stage or unstage hunk")
	end,
})

map("n", "<leader>gw", function()
	local result = vim.system({ "git", "worktree", "list", "--porcelain", "-z" }, { cwd = root }):wait()
	if result.code ~= 0 then
		return vim.notify(result.stderr, vim.log.levels.WARN)
	end
	local trees = {}
	for record in result.stdout:gmatch("(.-)%z%z") do
		local path = record:match("^worktree ([^%z]+)")
		if path and not record:find("%zbare") then
			table.insert(trees, { path = path, branch = record:match("%zbranch refs/heads/([^%z]+)") or "detached" })
		end
	end
	vim.ui.select(trees, {
		prompt = "Copy worktree path",
		format_item = function(tree)
			return tree.branch .. "  " .. tree.path
		end,
	}, function(tree)
		if tree then
			vim.fn.setreg("+", tree.path)
			vim.notify("Copied " .. tree.path)
		end
	end)
end, { desc = "Copy worktree path" })

map({ "n", "x" }, "<leader>gy", function()
	local file = vim.api.nvim_buf_get_name(0)
	local path = vim.fs.relpath(root, file)
	local function clean(args)
		return vim.system(vim.list_extend({ "git", "--literal-pathspecs" }, args), { cwd = root }):wait().code == 0
	end
	if
		not path
		or vim.bo.modified
		or vim.bo.buftype ~= ""
		or not clean({ "ls-files", "--error-unmatch", "--", path })
		or not clean({ "diff", "--quiet", "HEAD", "--", path })
	then
		return vim.notify("Use a tracked file matching HEAD. For local edits use Space al.", vim.log.levels.WARN)
	end
	Snacks.gitbrowse({
		what = "permalink",
		notify = false,
		open = function(url)
			vim.fn.setreg("+", url)
			vim.notify("Copied " .. url)
		end,
	})
end, { desc = "Copy commit permalink" })
