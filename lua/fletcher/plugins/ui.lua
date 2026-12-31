-- Keep filenames legible when switching between dark and light themes.
vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("FletcherContrast", { clear = true }),
	callback = function()
		local dark = vim.o.background == "dark"
		vim.api.nvim_set_hl(0, "FletcherExplorerFile", {
			fg = dark and "#FFFFFF" or "#111827",
			ctermfg = dark and 15 or 0,
		})
	end,
})
vim.cmd.colorscheme("nord")

local root = require("fletcher.config.workspace").root
require("lualine").setup({
	sections = {
		lualine_b = { function() return vim.fs.basename(root) end, "branch", "diagnostics" },
	},
	tabline = { lualine_a = { "buffers" } },
})

-- Start with a structural overview in source files with folding queries.
vim.api.nvim_create_autocmd("BufWinEnter", {
	group = vim.api.nvim_create_augroup("FletcherStructure", { clear = true }),
	callback = function(ev)
		if vim.bo[ev.buf].buftype ~= "" or vim.wo.diff then
			return
		end
		local lang = vim.treesitter.language.get_lang(vim.bo[ev.buf].filetype)
		if not lang or not vim.treesitter.language.add(lang) then
			return
		end
		if not vim.treesitter.highlighter.active[ev.buf] then
			vim.treesitter.start(ev.buf, lang)
		end
		if lang ~= "markdown" and lang ~= "diff" and vim.treesitter.query.get(lang, "folds") then
			vim.wo.foldmethod = "expr"
			vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
			vim.wo.foldtext = ""
			vim.wo.foldlevel = 0
		end
	end,
})
