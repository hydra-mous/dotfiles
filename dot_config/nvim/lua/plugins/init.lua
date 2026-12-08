-- lua/plugins/init.lua
--
-- Loader đệ quy, strict như LazyVim: MỌI file trong lua/plugins/** phải trả về
--   * 1 lazy spec:        return { "user/repo", opts = {} }
--   * hoặc nhiều spec:    return { { "a/b" }, { "c/d" } }
--   * hoặc `return {}` để tắt tạm file đó
-- File sai quy ước bị báo lỗi và bỏ qua; các file khác vẫn nạp bình thường.
-- Config riêng của plugin đặt ở lua/features/<tên>/, không đặt ở đây.

local uv = vim.uv

---@class PluginsLoader.Entry
---@field name string
---@field kind string

---@return string
local function plugins_dir()
	return vim.fn.stdpath("config") .. "/lua/plugins"
end

---Kiểm tra một table có phải là 1 lazy spec đơn.
---@param value any
---@return boolean
local function is_plugin_spec(value)
	if type(value) ~= "table" then
		return false
	end
	return type(value[1]) == "string"
		or value.import ~= nil
		or value.dir ~= nil
		or value.url ~= nil
		or value.name ~= nil
end

---Gom spec từ giá trị module trả về (1 spec, hoặc danh sách spec, có thể lồng nhau).
---Trả về `false` nếu có phần tử không phải spec hợp lệ.
---@param value any
---@param out LazySpec[]
---@return boolean ok
local function collect(value, out)
	if type(value) ~= "table" then
		return false
	end
	if next(value) == nil then
		return true -- `return {}` = cố ý tắt plugin
	end
	if is_plugin_spec(value) then
		out[#out + 1] = value
		return true
	end
	if #value == 0 then
		return false -- có key nhưng không có phần tử: không phải danh sách spec
	end
	for _, item in ipairs(value) do
		if not collect(item, out) then
			return false
		end
	end
	return true
end

---Quét đệ quy thư mục, trả về tên module (dạng "plugins.ui.lualine") của mọi file .lua.
---Bỏ qua `plugins/init.lua` (chính file này).
---@param dir string Đường dẫn tuyệt đối
---@param modname string Tên module tương ứng với `dir`
---@param out string[]
local function scan(dir, modname, out)
	local handle = uv.fs_scandir(dir)
	if not handle then
		return
	end

	---@type PluginsLoader.Entry[]
	local entries = {}
	while true do
		local name, kind = uv.fs_scandir_next(handle)
		if not name then
			break
		end
		entries[#entries + 1] = { name = name, kind = kind }
	end
	table.sort(entries, function(a, b)
		return a.name < b.name
	end)

	for _, entry in ipairs(entries) do
		if entry.kind == "directory" then
			scan(dir .. "/" .. entry.name, modname .. "." .. entry.name, out)
		elseif entry.kind == "file" and entry.name:match("%.lua$") then
			local is_root_init = modname == "plugins" and entry.name == "init.lua"
			if not is_root_init then
				out[#out + 1] = modname .. "." .. (entry.name:gsub("%.lua$", ""))
			end
		end
	end
end

---Nạp mọi module trong lua/plugins/** và gom spec thành một danh sách phẳng.
---@return LazySpec[]
local function load_specs()
	---@type LazySpec[]
	local specs = {}
	---@type string[]
	local problems = {}

	---@type string[]
	local mods = {}
	scan(plugins_dir(), "plugins", mods)

	for _, mod in ipairs(mods) do
		local ok, value = pcall(require, mod)
		if not ok then
			problems[#problems + 1] = ("%s\n    %s"):format(mod, tostring(value))
		else
			---@type LazySpec[]
			local found = {}
			if collect(value, found) then
				vim.list_extend(specs, found)
			else
				problems[#problems + 1] = ("%s\n    không trả về lazy spec hợp lệ"):format(mod)
			end
		end
	end

	if #problems > 0 then
		-- schedule: để notify hiện sau khi UI (noice, ...) đã sẵn sàng
		vim.schedule(function()
			vim.notify(
				"Lỗi trong lua/plugins/ (file ở đây chỉ được chứa lazy spec;\n"
					.. "config riêng hãy đặt ở lua/features/):\n\n  - "
					.. table.concat(problems, "\n  - "),
				vim.log.levels.ERROR
			)
		end)
	end

	return specs
end

return load_specs()
