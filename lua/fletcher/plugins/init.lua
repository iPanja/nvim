vim.g.diffs_review = { layout = "unified" }

vim.pack.add({
	"https://github.com/folke/snacks.nvim",
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/olimorris/codecompanion.nvim",
	"https://github.com/MeanderingProgrammer/render-markdown.nvim",
	"https://github.com/shaunsingh/nord.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/folke/which-key.nvim",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/nvim-treesitter/nvim-treesitter",
	"https://github.com/lewis6991/gitsigns.nvim",
	"https://github.com/tpope/vim-fugitive",
	"https://github.com/tpope/vim-commentary",
	"https://github.com/pwntester/octo.nvim",
	"https://github.com/barrettruth/diffs.nvim",
	"https://github.com/barrettruth/diffs-collection.nvim",
})

require("fletcher.plugins.ui")
require("fletcher.plugins.navigation")
require("fletcher.plugins.workflow")
require("fletcher.plugins.languages")
require("fletcher.plugins.git")
require("fletcher.plugins.review")
require("fletcher.plugins.mentor")
