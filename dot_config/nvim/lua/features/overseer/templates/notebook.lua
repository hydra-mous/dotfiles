---Notebook glue: keep molten outputs in sync with *.ipynb files
---(adapted from the molten-nvim wiki "notebook setup").
local M = {}

---Pick a kernel (from notebook metadata, else the active venv) and import outputs.
---@param event { file: string }
---@return nil
local function import_output(event)
	vim.schedule(function()
		require("lazy").load({ plugins = { "molten-nvim" } })
		local kernels = vim.fn.MoltenAvailableKernels()

		local ok, decoded = pcall(function()
			local fh = assert(io.open(event.file, "r"))
			local content = fh:read("a")
			fh:close()
			return vim.json.decode(content)
		end)

		---@type string?
		local kernel_name = ok and decoded.metadata and decoded.metadata.kernelspec and decoded.metadata.kernelspec.name
			or nil

		if not kernel_name or not vim.tbl_contains(kernels, kernel_name) then
			kernel_name = nil
			local venv = os.getenv("VIRTUAL_ENV") or os.getenv("CONDA_PREFIX")
			if venv then
				kernel_name = string.match(venv, "/.+/(.+)")
			end
		end

		if kernel_name and vim.tbl_contains(kernels, kernel_name) then
			vim.cmd(("MoltenInit %s"):format(kernel_name))
		end
		pcall(vim.cmd, "MoltenImportOutput")
	end)
end

---Create the *.ipynb autocmds. Call once from molten's `init`.
---@return nil
function M.setup()
	local group = vim.api.nvim_create_augroup("RunnerNotebook", { clear = true })

	vim.api.nvim_create_autocmd("BufAdd", {
		group = group,
		pattern = "*.ipynb",
		callback = import_output,
		desc = "[NOTEBOOK]: import molten outputs",
	})

	vim.api.nvim_create_autocmd("BufEnter", {
		group = group,
		pattern = "*.ipynb",
		callback = function(event)
			if vim.api.nvim_get_vvar("vim_did_enter") ~= 1 then
				import_output(event)
			end
		end,
		desc = "[NOTEBOOK]: import molten outputs on startup",
	})

	vim.api.nvim_create_autocmd("BufWritePost", {
		group = group,
		pattern = "*.ipynb",
		callback = function()
			local ok, status = pcall(require, "molten.status")
			if ok and status.initialized() == "Molten" then
				vim.cmd("MoltenExportOutput!")
			end
		end,
		desc = "[NOTEBOOK]: export molten outputs",
	})
end

return M
