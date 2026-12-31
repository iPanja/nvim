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
	group = vim.api.nvim_create_augroup("FletcherLanguage", { clear = true }),
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client and client:supports_method("textDocument/definition", ev.buf) then
			vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = ev.buf, desc = "Go to definition" })
		end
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
