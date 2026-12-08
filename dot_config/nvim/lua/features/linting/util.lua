---@class linting.Util
local M = {}

--- Ngữ cảnh của buffer hiện tại
---@return linting.Ctx
function M.current_ctx()
	local filename = vim.api.nvim_buf_get_name(0)
	return {
		filename = filename,
		dirname = vim.fs.dirname(filename) or vim.uv.cwd()
	}
end

--- Tìm một trong các file đánh dấu từ thư mục của buffer đi ngược lên thư mục cha.
---@param ctx linting.Ctx
---@param markers string[]
---@return boolean
function M.has_upward(ctx, markers)
	return vim.fs.find(markers, { upward = true, path = ctx.dirname })[1] ~= nil
end

--- Trì hoãn `fn` cho đến khi không có lời gọi mới trong `ms` mili giây.
---@param ms integer
---@param fn fun()
---@return fun()
function M.debounce(ms, fn)
	local timer = assert(vim.uv.new_timer())
	return function()
		timer:start(ms, 0, vim.schedule_wrap(fn))
	end
end

return M
