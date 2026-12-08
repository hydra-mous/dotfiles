---Small helper actions shared by the runner keymaps.
local M = {}

---Restart the most recently created overseer task.
---@return nil
function M.restart_last()
	local overseer = require("overseer")
	local tasks = overseer.list_tasks({ recent_first = true })
	if vim.tbl_isempty(tasks) then
		vim.notify("No overseer tasks yet", vim.log.levels.WARN)
		return
	end
	overseer.run_action(tasks[1], "restart")
end

return M
