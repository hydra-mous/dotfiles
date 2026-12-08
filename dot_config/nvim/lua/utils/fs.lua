---@class utils.fs
local M = {}

---@class utils.fs.ScanOpts
---@field recursive?    boolean     Recursive scan - Quét đệ quy thư mục ( default = true )
---@field ignore_dirs?  string[]    Name of directories to be ignored - Bỏ qua những thư mục ở mọi cấp ( default = {} )

---@param dir string Directory path - Đường dẫn thư mục
---@param mod string Module's name relate to directory - Tên module tương ứng trong đường dẫn thư mục
---@param root string Main module's name, exclude file "init.lua" -- Tên module gốc, bỏ qua file "init.lua"
---@param opts { recursive: boolean, ignore_dirs: table<string, boolean> }
---@param out string[]
local function walk(dir, mod, root, opts, out)
	---@type { name: string, type: string}[]
	local entries = {}

	for name, type in vim.fs.dir(dir) do
		entries[#entries + 1] = { name = name, type = type }
	end

	table.sort(entries, function(a, b)
		return a.name < b.name
	end)

	for _, e in ipairs(entries) do
		if e.type == "directory" then
			if opts.recursive and not opts.ignore_dirs[e.name] then
				walk(dir .. "/" .. e.name, mod .. "." .. e.name, root, opts, out)
			end
		elseif e.type == "file" and e.name:sub(-4) == ".lua" then
			local base = e.name:sub(1, -5)

			if base:sub(1, 1) ~= "_" then
				if base == "init" then
					if mod ~= root then
						out[#out + 1] = mod
					end
				else
					out[#out + 1] = mod .. "." .. base
				end
			end
		end
	end
end

---@param modname   string
---@param opts?     utils.fs.ScanOpts
---@return string[] modules Danh sách tên module, đã sắp xếp theo thứ tự chữ cái
function M.scan(modname, opts)
	opts = opts or {}
	local ignore = {}
	for _, d in ipairs(opts.ignore_dirs or {}) do
		ignore[d] = true
	end

	local dir = vim.fn.stdpath("config") .. "/lua/" .. (modname:gsub("%.", "/"))
	---@type string[]
	local out = {}
	if vim.uv.fs_stat(dir) then
		walk(dir, modname, modname, {
			recursive = opts.recursive ~= false,
			ignore_dirs = ignore,
		}, out)
	end
	return out
end

---Lấy tên cuối của module: `"plugins.lsp.lang.lua_ls"` -> `"lua_ls"`.
---@param mod string
---@return string
function M.basename(mod)
	return mod:match("[^.]+$")
end

return M
