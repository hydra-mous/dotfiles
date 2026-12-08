---@type LazySpec
return {
	"stevearc/overseer.nvim",
	cmd = {
		"OverseerRun",
		"OverseerToggle",
		"OverseerOpen",
		"OverseerClose",
		"OverseerBuild",
		"OverseerQuickAction",
		"OverseerTaskAction",
		"OverseerRunCmd",
	},
	keys = {
		{ "<leader>rr", "<cmd>OverseerRun<cr>", desc = "[RUN]: run task" },
		{ "<leader>rt", "<cmd>OverseerToggle<cr>", desc = "[RUN]: toggle task list" },
		{ "<leader>ra", "<cmd>OverseerQuickAction<cr>", desc = "[RUN]: quick action" },
		{ "<leader>rA", "<cmd>OverseerTaskAction<cr>", desc = "[RUN]: task action" },
		{ "<leader>rb", "<cmd>OverseerBuild<cr>", desc = "[RUN]: task builder" },
		{
			"<leader>rR",
			function()
				require("features.overseer.templates.actions").restart_last()
			end,
			desc = "[RUN]: restart last task",
		},
	},
	---@module "overseer"
	---@type overseer.SetupOpts
	opts = {
		dap = true,
		templates = { "builtin" },
		task_list = {
			direction = "bottom",
			min_height = 10,
			max_height = 20,
			default_detail = 1,
		},
		form = { border = "rounded" },
		confirm = { border = "rounded" },
		task_win = { border = "rounded" },
	},
	config = function(_, opts)
		require("overseer").setup(opts)
		require("features.overseer.templates").register()
	end,
}
