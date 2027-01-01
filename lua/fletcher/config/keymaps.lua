require("which-key").setup({
	spec = {
		{ "<leader>a", group = "Agent", mode = { "n", "x" } },
		{ "<leader>b", group = "Buffers" },
		{ "<leader>c", group = "Code", mode = { "n", "x" } },
		{ "<leader>f", group = "Find" },
		{ "<leader>g", group = "Git", mode = { "n", "x" } },
		{ "<leader>q", group = "Quickfix" },
		{ "<leader>s", group = "Session" },
		{ "<leader>t", group = "Tabs" },
		{ "<leader>w", group = "Windows" },
	},
})

local function leader(keys, action, desc)
	vim.keymap.set("n", "<leader>" .. keys, action, { desc = desc })
end

leader("?", function()
	Snacks.picker.keymaps()
end, "Search keymaps")

leader("wh", "<C-w>h", "Focus left")
leader("wj", "<C-w>j", "Focus below")
leader("wk", "<C-w>k", "Focus above")
leader("wl", "<C-w>l", "Focus right")
leader("wp", "<C-w>p", "Previous window")
leader("wv", "<C-w>v", "Split vertically")
leader("ws", "<C-w>s", "Split horizontally")
leader("we", "<C-w>=", "Equalize window sizes")
leader("w=", "<C-w>=", "Equalize window sizes")
leader("wc", "<C-w>c", "Close window")

leader("bn", "<cmd>bnext<cr>", "Next buffer")
leader("bp", "<cmd>bprevious<cr>", "Previous buffer")
leader("bb", "<C-^>", "Alternate buffer")
leader("bd", function()
	Snacks.bufdelete()
end, "Close buffer and keep splits")

leader("tn", "<cmd>tabnext<cr>", "Next tab")
leader("tp", "<cmd>tabprevious<cr>", "Previous tab")
leader("tt", "<cmd>tabnew<cr>", "New tab")
leader("tc", "<cmd>tabclose<cr>", "Close tab")
