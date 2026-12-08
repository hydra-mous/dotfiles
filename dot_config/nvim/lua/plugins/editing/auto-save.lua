---@type LazySpec
return {
	"okuuva/auto-save.nvim",
	event = { "InsertLeave", "TextChanged", "FocusLost" },
	cmd = "ASToggle",
	keys = {
		{ "<leader>es", "<cmd>ASToggle<cr>", desc = "[Editing]: Toggle autosave" },
	},
	---@type table
	opts = {
		enabled = true,
		trigger_events = {
			-- Save immediately when leaving the buffer or the window
			immediate_save = { "BufLeave", "FocusLost", "QuitPre", "VimSuspend" },
			-- Save after a pause (debounced), never while typing
			defer_save = { "InsertLeave", "TextChanged" },
			cancel_deferred_save = { "InsertEnter" },
		},
		debounce_delay = 1500,
		---Only save real, modifiable, named file buffers
		---@param buf integer
		---@return boolean
		condition = function(buf)
			local bo = vim.bo[buf]
			if not bo.modifiable or not bo.modified or bo.buftype ~= "" then
				return false
			end
			if vim.api.nvim_buf_get_name(buf) == "" then
				return false
			end
			local excluded = { "gitcommit", "gitrebase", "oil", "TelescopePrompt" }
			return not vim.tbl_contains(excluded, bo.filetype)
		end,
	},
	config = function(_, opts)
		require("auto-save").setup(opts)

		-- Flag so other plugins (conform) can tell an autosave from a manual :w
		local group = vim.api.nvim_create_augroup("AutosaveFlag", { clear = true })
		vim.api.nvim_create_autocmd("User", {
			group = group,
			pattern = "AutoSaveWritePre",
			callback = function()
				vim.g.autosave_in_progress = true
			end,
		})
		vim.api.nvim_create_autocmd("User", {
			group = group,
			pattern = "AutoSaveWritePost",
			callback = function()
				vim.g.autosave_in_progress = false
			end,
		})
	end,
}
