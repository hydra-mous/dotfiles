-- lua/core/init.lua
-- VN: Tự động nạp mọi file "lua" trong thư mục lua/core/ - trừ file init.lua.
-- EN: Auto load every "lua" file in folder lua/core/ - except file init.lua.

local uv = vim.uv

---@type string[]
local priority = { "options", "keymaps", "autocmds" }

---@return table<string, boolean>
local function discover()
	local dir = vim.fn.stdpath("config") .. "/lua/core"

	---@type table<string, boolean>
	local found = {}

	local handle = uv.fs_scandir(dir)
	while handle do
		local name, kind = uv.fs_scandir_next(handle)
		if not name then
			break
		end

		if kind == "file" and name:match("%.lua$") and name ~= "init.lua" then
			found[(name:gsub("%.lua$", ""))] = true
		end
	end

	return found
end

---@param found table<string, boolean>
---@return string[]
local function build_order(found)
	---@type string[]
	local ordered = {}

	for _, name in ipairs(priority) do
		if found[name] then
			ordered[#ordered + 1] = name
			found[name] = nil
		end
	end

	---@type string[]
	local rest = vim.tbl_keys(found)
	table.sort(rest)
	vim.list_extend(ordered, rest)

	return ordered
end

for _, name in ipairs(build_order(discover())) do
	local ok, err = pcall(require, "core." .. name)
	if not ok then
		vim.notify(("[ERROR]: Error on loading core.%s:\n%s"):format(name, err), vim.log.levels.ERROR)
	end
end
