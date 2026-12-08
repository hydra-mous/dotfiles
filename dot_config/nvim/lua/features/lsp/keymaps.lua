local M = {}

---@param picker string Name in Snacks.picker
---@param fallback fun()
---@return fun()
local function pick(picker, fallback)
	return function()
		local snacks = rawget(_G, "Snacks")
		if snacks and snacks.picker and snacks.picker[picker] then
			snacks.picker[picker]()
		else
			fallback()
		end
	end
end

---@param client vim.lsp.Client
---@param bufnr integer
local function on_attach(client, bufnr)
	---@param mode string | string[]
	---@param lhs string
	---@param rhs string | function
	---@param desc string
	local function map(mode, lhs, rhs, desc)
		vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = "[LSP]: " .. desc })
	end

	-- NAVIGATION
	map("n", "gd", pick("lsp_definitions", vim.lsp.buf.definition), "Definition")
	map("n", "gD", vim.lsp.buf.declaration, "Declaration")
	map("n", "gr", pick("lsp_references", vim.lsp.buf.references), "References")
	map("n", "gi", pick("lsp_implementations", vim.lsp.buf.implementation), "Implementation")
	map("n", "gt", pick("lsp_type_definitions", vim.lsp.buf.type_definition), "Type definition")
	map("n", "<leader>ss", pick("lsp_symbols", vim.lsp.buf.document_symbol), "Document symbols")
	map("n", "<leader>sS", pick("lsp_workspace_symbols", vim.lsp.buf.workspace_symbol), "Workspace symbols")

	-- DOCS
	map("n", "K", vim.lsp.buf.hover, "Hover")
	map({ "n", "i" }, "<C-s>", vim.lsp.buf.signature_help, "Signature help")
	map("n", "[d", function()
		vim.diagnostic.jump({ count = -1, float = true })
	end, "Prev Diagnostic")
	map("n", "]d", function()
		vim.diagnostic.jump({ count = 1, float = true })
	end, "Next Diagnostic")

	-- UTILS
	map("n", "<leader>cli", "<cmd>LspInfo<cr>", "Info")
	map("n", "<leader>clr", "<cmd>LspRestart<cr>", "Restart")
	map("n", "<leader>cls", "<cmd>LspStop<cr>", "Stop")
	map("n", "<leader>cla", "<cmd>LspStart<cr>", "Start")
	map("n", "<leader>cll", "<cmd>LspLog<cr>", "Log")

	-- Inlay hints
	if client:supports_method("textDocument/inlayHint", bufnr) then
		vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
		map("n", "<leader>uh", function()
			local on = vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
			vim.lsp.inlay_hint.enable(not on, { bufnr = bufnr })
		end, "Toggle inlay hints")
	end

	-- Code lens (API differs between Neovim versions, so guarded)
	if client:supports_method("textDocument/codeLens", bufnr) and vim.lsp.codelens then
		if vim.lsp.codelens.enable then
			pcall(vim.lsp.codelens.enable, true, { bufnr = bufnr })
		end
		map({ "n", "v" }, "<leader>cl", vim.lsp.codelens.run, "Run code lens")
	end

	-- Highlight the symbol under the cursor
	if client:supports_method("textDocument/documentHighlight", bufnr) then
		local group = vim.api.nvim_create_augroup("phantom_lsp_highlight_" .. bufnr, { clear = true })
		vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
			group = group,
			buffer = bufnr,
			callback = vim.lsp.buf.document_highlight,
		})
		vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
			group = group,
			buffer = bufnr,
			callback = vim.lsp.buf.clear_references,
		})
		vim.api.nvim_create_autocmd("LspDetach", {
			group = group,
			buffer = bufnr,
			once = true,
			callback = function()
				vim.lsp.buf.clear_references()
				pcall(vim.api.nvim_del_augroup_by_id, group)
			end,
		})
	end
end

function M.setup()
	vim.api.nvim_create_autocmd("LspAttach", {
		group = vim.api.nvim_create_augroup("lsp_attach", { clear = true }),
		callback = function(args)
			local client = vim.lsp.get_client_by_id(args.data.client_id)
			if client then
				on_attach(client, args.buf)
			end
		end,
	})
end

return M
