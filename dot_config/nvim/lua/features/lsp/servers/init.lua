---@class features.lsp.Config : vim.lsp.Config
---@field enable? boolean  false = only register the config; a plugin starts the server (jdtls, roslyn, rust_analyzer)

local M = {}

local GLOB = "lua/features/lsp/servers/*.lua"

-- Servers mason-lspconfig cannot install (installed elsewhere: Qt, rustup, mason-tool-installer).
-- This is the only place that needs an edit when a server has a non-standard install.
---@type table<string, boolean>
M.not_in_mason = { qmlls = true, rust_analyzer = true}

---Every server = one file in this folder. Drop a file in, it is picked up.
---@return string[]
function M.names()
	local names = {}
	for _, path in ipairs(vim.api.nvim_get_runtime_file(GLOB, true)) do
		local name = vim.fn.fnamemodify(path, ":t:r")
		if name ~= "init" then
			names[#names + 1] = name
		end
	end
	table.sort(names)
	return names
end

---Names for mason-lspconfig `ensure_installed` (single source of truth: this folder).
---@return string[]
function M.mason_names()
	return vim.tbl_filter(function(name)
		return not M.not_in_mason[name]
	end, M.names())
end

---Register every server config with vim.lsp.config and return the names to enable.
---@return string[]
function M.load()
	---@type string[]
	local enabled = {}
	for _, name in ipairs(M.names()) do
		local ok, cfg = pcall(require, "features.lsp.servers." .. name)
		if not ok then
			vim.notify(("[lsp] servers/%s.lua failed: %s"):format(name, cfg), vim.log.levels.ERROR)
		elseif type(cfg) == "table" then
			---@cast cfg features.lsp.Config
			local conf = vim.tbl_extend("force", {}, cfg)
			conf.enable = nil
			vim.lsp.config(name, conf)
			if cfg.enable ~= false then
				enabled[#enabled + 1] = name
			end
		end
	end
	return enabled
end

return M
