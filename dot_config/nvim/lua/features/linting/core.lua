local cfg = require("config.linting.config")
local util = require("config.linting.util")

---@class linting.core
local M = {}

---Mô tả trạng thái bằng tiếng Việt (dùng cho `:LintInfo`).
---@type table<linting.Status, string>
local labels = {
	ok = "đang chạy được",
	unknown = "không có trong nvim-lint (sai tên?)",
	missing = "chưa cài (kiểm tra :Mason)",
	skipped = "bị bỏ qua (điều kiện chưa thỏa)",
}

---Lấy bảng cấu hình của một linter (một số linter là hàm trả về bảng).
---@param lint table
---@param name string
---@return table|nil
local function get_linter(lint, name)
	local linter = lint.linters[name]
	if type(linter) == "function" then linter = linter() end
	return linter
end

---Kiểm tra một linter có chạy được với buffer hiện tại hay không.
---@param name string
---@param ctx linting.Ctx
---@return linting.Status
function M.status(name, ctx)
	local linter = get_linter(require("lint"), name)
	if not linter then return "unknown" end

	local cmd = linter.cmd
	if type(cmd) == "function" then cmd = cmd() end
	if type(cmd) ~= "string" or vim.fn.executable(cmd) ~= 1 then return "missing" end

	local cond = cfg.conditions[name]
	if cond and not cond(ctx) then return "skipped" end
	return "ok"
end

---Chạy các linter đủ điều kiện cho buffer hiện tại.
function M.run()
	if vim.g.disable_lint or vim.b.disable_lint then return end
	if vim.bo.buftype ~= "" or vim.api.nvim_buf_get_name(0) == "" then return end

	local lint = require("lint")
	local ctx = util.current_ctx()
	---@type string[]
	local names = {}
	for _, name in ipairs(lint.linters_by_ft[vim.bo.filetype] or {}) do
		if M.status(name, ctx) == "ok" then names[#names + 1] = name end
	end
	if #names > 0 then lint.try_lint(names) end
end

---Xóa diagnostic của mọi linter đã khai báo (dùng khi tắt lint).
function M.clear_all()
	local lint = require("lint")
	for _, names in pairs(lint.linters_by_ft) do
		for _, name in ipairs(names) do
			vim.diagnostic.reset(lint.get_namespace(name))
		end
	end
end

---Bật/tắt lint toàn cục.
function M.toggle()
	vim.g.disable_lint = not vim.g.disable_lint
	if vim.g.disable_lint then M.clear_all() else M.run() end
	vim.notify("Lint: " .. (vim.g.disable_lint and "OFF" or "ON"))
end

---Hiển thị linter của filetype hiện tại và trạng thái từng cái.
function M.info()
	local names = require("lint").linters_by_ft[vim.bo.filetype] or {}
	if #names == 0 then
		return vim.notify(("Không có linter cho filetype `%s`"):format(vim.bo.filetype))
	end
	local ctx = util.current_ctx()
	---@type string[]
	local lines = {}
	for _, name in ipairs(names) do
		lines[#lines + 1] = ("%s: %s"):format(name, labels[M.status(name, ctx)])
	end
	vim.notify(table.concat(lines, "\n"), vim.log.levels.INFO, { title = "LintInfo" })
end

return M
