-- lua/features/finder/secrets.lua
-- Keep secret files out of pickers. Telescope can be fully covered (previews + grep results);
-- fff cannot, see features/finder/fff.lua.

local M = {}

---Lua patterns matched against a file's basename.
---@type string[]
M.name_patterns = {
	"^%.env",
	"%.pem$",
	"%.key$",
	"%.p12$",
	"%.pfx$",
	"%.kdbx$",
	"^id_rsa",
	"^id_ed25519",
}

---ripgrep globs that exclude the same files from grep results.
---Keep in sync with `name_patterns` (different syntax, same list).
---`.env.example` is excluded from grep too; it can still be found by the file pickers.
---@type string[]
M.rg_globs = {
	"!**/.env",
	"!**/.env.*",
	"!**/*.pem",
	"!**/*.key",
	"!**/*.p12",
	"!**/*.pfx",
	"!**/*.kdbx",
	"!**/id_rsa*",
	"!**/id_ed25519*",
}

---Largest file (in bytes) that telescope will preview.
M.max_preview_bytes = 500 * 1024

---@param path string
---@return boolean
function M.is_secret(path)
	local name = vim.fs.basename(path)
	for _, pattern in ipairs(M.name_patterns) do
		if name:match(pattern) then
			return true
		end
	end
	return false
end

---ripgrep arguments (`--glob=...`) that exclude secret files.
---@return string[]
function M.rg_args()
	return vim.tbl_map(function(glob)
		return "--glob=" .. glob
	end, M.rg_globs)
end

---Telescope `buffer_previewer_maker` that hides secrets and skips huge files.
---@param filepath string
---@param bufnr integer
---@param opts table
function M.buffer_previewer_maker(filepath, bufnr, opts)
	if M.is_secret(filepath) then
		vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, { "Preview disabled (sensitive file)" })
		return
	end

	local stat = vim.uv.fs_stat(filepath)
	if stat and stat.size > M.max_preview_bytes then
		vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, { "File too large to preview" })
		return
	end

	require("telescope.previewers").buffer_previewer_maker(filepath, bufnr, opts)
end

return M
