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

-- Keep Tree-sitter folds available without hiding source lines on open.
vim.api.nvim_create_autocmd("BufWinEnter", {
	group = vim.api.nvim_create_augroup("FletcherStructure", { clear = true }),
	callback = function(ev)
		if vim.bo[ev.buf].buftype ~= "" or vim.wo.diff then
			return
		end
		local lang = vim.treesitter.language.get_lang(vim.bo[ev.buf].filetype)
		local loaded = lang and vim.treesitter.language.add(lang)
		if loaded and not vim.treesitter.highlighter.active[ev.buf] then
			vim.treesitter.start(ev.buf, lang)
		end
		-- Window-local fold options persist across buffer switches.
		if loaded and lang ~= "markdown" and lang ~= "diff" and vim.treesitter.query.get(lang, "folds") then
			vim.wo.foldenable = not vim.w.snacks_picker_preview
			vim.wo.foldmethod = "expr"
			vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
			vim.wo.foldtext = ""
			vim.wo.foldlevel = 99
		else
			vim.wo.foldenable = false
			vim.wo.foldmethod = "manual"
			vim.wo.foldexpr = "0"
		end
	end,
})
