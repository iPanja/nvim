require("mason").setup()

-- Make Neovim's Lua API available only when editing this configuration.
if require("fletcher.config.workspace").root == vim.fs.normalize(vim.fn.stdpath("config")) then
	vim.lsp.config("lua_ls", {
		settings = {
			Lua = {
				runtime = { version = "LuaJIT" },
				workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
			},
		},
	})
end

local group = vim.api.nvim_create_augroup("FletcherLanguage", { clear = true })

local function pick(source)
	return function()
		Snacks.picker[source]()
	end
end

local function format()
	-- Neovim infers a range only for characterwise and linewise selections.
	if vim.fn.mode() == vim.keycode("<C-v>") then
		vim.notify("Select characters or whole lines to format", vim.log.levels.WARN)
		return
	end
	vim.lsp.buf.format({ async = true })
end

local function language_maps(ev)
	local client = vim.lsp.get_client_by_id(ev.data.client_id)
	if not client then
		return
	end

	local function map(method, lhs, action, desc, mode)
		if method and not client:supports_method(method, ev.buf) then
			return
		end
		mode = mode or "n"
		if ev.event == "LspAttach" then
			vim.keymap.set(mode, lhs, action, { buffer = ev.buf, desc = desc })
			return
		end

		-- LspDetach fires before the departing client leaves the buffer.
		for _, other in ipairs(vim.lsp.get_clients({ bufnr = ev.buf, method = method })) do
			if other.id ~= client.id then
				return
			end
		end
		pcall(vim.keymap.del, mode, lhs, { buffer = ev.buf })
	end

	map("textDocument/definition", "gd", pick("lsp_definitions"), "Go to definition")
	map("textDocument/declaration", "gD", pick("lsp_declarations"), "Go to declaration")
	map("textDocument/typeDefinition", "gy", pick("lsp_type_definitions"), "Go to type definition")
	map("textDocument/references", "<leader>cr", pick("lsp_references"), "Find references")
	map("textDocument/prepareCallHierarchy", "<leader>ci", pick("lsp_incoming_calls"), "Find callers")
	map("textDocument/prepareCallHierarchy", "<leader>co", pick("lsp_outgoing_calls"), "Find callees")
	map("textDocument/documentSymbol", "<leader>cs", pick("lsp_symbols"), "Symbols in buffer (LSP)")
	map("workspace/symbol", "<leader>cS", pick("lsp_workspace_symbols"), "Symbols in workspace")
	map(nil, "<leader>cj", function()
		vim.diagnostic.jump({ count = vim.v.count1 })
	end, "Next diagnostic")
	map(nil, "<leader>ck", function()
		vim.diagnostic.jump({ count = -vim.v.count1 })
	end, "Previous diagnostic")
	map(nil, "<leader>cl", function()
		vim.diagnostic.open_float({ scope = "line", source = true })
	end, "Diagnostics on current line")
	map(nil, "<leader>ct", function()
		local enable = not vim.diagnostic.config().virtual_lines
		vim.diagnostic.config({ virtual_lines = enable and { current_line = true } or false })
		vim.notify("Current-line diagnostics " .. (enable and "on" or "off"))
	end, "Toggle diagnostics below current line")
	map(nil, "<leader>cd", pick("diagnostics_buffer"), "Diagnostics in buffer")
	map(nil, "<leader>cD", pick("diagnostics"), "Diagnostics in project")
	map("textDocument/codeAction", "<leader>ca", vim.lsp.buf.code_action, "Code actions", { "n", "x" })
	map("textDocument/rename", "<leader>cn", vim.lsp.buf.rename, "Rename symbol")
	map("textDocument/formatting", "<leader>cf", format, "Format buffer")
	map("textDocument/rangeFormatting", "<leader>cf", format, "Format selection", "x")
end

vim.api.nvim_create_autocmd({ "LspAttach", "LspDetach" }, { group = group, callback = language_maps })

local icons = {
	Method = "󰆧",
	Function = "󰊕",
	Constructor = "",
	Field = "󰜢",
	Variable = "󰀫",
	Class = "󰠱",
	Interface = "",
	Module = "",
	Property = "󰜢",
	Keyword = "󰌋",
	Snippet = "",
	File = "󰈙",
	Folder = "󰉋",
}
vim.opt.completeopt:append({ "menuone", "noselect", "popup" })
vim.api.nvim_create_autocmd("LspAttach", {
	group = group,
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client and client:supports_method("textDocument/completion", ev.buf) then
			vim.lsp.completion.enable(true, client.id, ev.buf, {
				autotrigger = true,
				convert = function(item)
					local kind = vim.lsp.protocol.CompletionItemKind[item.kind] or "Text"
					return { kind = (icons[kind] or "󰉿") .. " " .. kind }
				end,
			})
		end
	end,
})

vim.lsp.enable({ "lua_ls", "gopls", "rust_analyzer", "ts_ls", "pyright" })
