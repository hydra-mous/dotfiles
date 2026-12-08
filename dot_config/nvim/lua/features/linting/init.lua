local cfg = require("config.linting.config")
local core = require("config.linting.core")
local util = require("config.linting.util")

---@class linting
local M = {}

-- API công khai cho keymap và các nơi khác gọi tới
M.run = core.run
M.toggle = core.toggle
M.info = core.info

---Khởi tạo nvim-lint: nạp linter, tinh chỉnh, đăng ký autocmd và lệnh `:LintInfo`.
function M.setup()
	local lint = require("lint")
	lint.linters_by_ft = cfg.linters_by_ft
	cfg.customize(lint)

	local debounced = util.debounce(cfg.debounce_ms, core.run)
	vim.api.nvim_create_autocmd(cfg.events, {
		group = vim.api.nvim_create_augroup("linting_run", { clear = true }),
		callback = function() debounced() end,
	})

	vim.api.nvim_create_user_command("LintInfo", core.info, { desc = "Trạng thái linter của buffer" })
end

return M
