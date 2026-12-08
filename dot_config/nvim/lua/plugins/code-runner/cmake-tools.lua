---@type LazySpec
return {
	"Civitasv/cmake-tools.nvim",
	-- Only active when nvim was started in a CMake project.
	cond = function()
		return vim.fn.filereadable(vim.fn.getcwd() .. "/CMakeLists.txt") == 1
	end,
	ft = { "c", "cpp", "cmake" },
	dependencies = { "nvim-lua/plenary.nvim", "stevearc/overseer.nvim" },
	keys = {
		{ "<leader>rmg", "<cmd>CMakeGenerate<cr>", desc = "[CMAKE]: generate" },
		{ "<leader>rmb", "<cmd>CMakeBuild<cr>", desc = "[CMAKE]: build" },
		{ "<leader>rmr", "<cmd>CMakeRun<cr>", desc = "[CMAKE]: run" },
		{ "<leader>rmd", "<cmd>CMakeDebug<cr>", desc = "[CMAKE]: debug" },
		{ "<leader>rmc", "<cmd>CMakeClean<cr>", desc = "[CMAKE]: clean" },
		{ "<leader>rmx", "<cmd>CMakeStopExecutor<cr>", desc = "[CMAKE]: stop executor" },
		{ "<leader>rmo", "<cmd>CMakeOpenExecutor<cr>", desc = "[CMAKE]: open executor" },
		{ "<leader>rmt", "<cmd>CMakeSelectBuildType<cr>", desc = "[CMAKE]: select build type" },
		{ "<leader>rmk", "<cmd>CMakeSelectKit<cr>", desc = "[CMAKE]: select kit" },
		{ "<leader>rmT", "<cmd>CMakeSelectBuildTarget<cr>", desc = "[CMAKE]: select build target" },
		{ "<leader>rml", "<cmd>CMakeSelectLaunchTarget<cr>", desc = "[CMAKE]: select launch target" },
	},
	opts = {
		cmake_command = "cmake",
		ctest_command = "ctest",
		cmake_use_preset = true,
		cmake_regenerate_on_save = true,
		cmake_generate_options = { "-DCMAKE_EXPORT_COMPILE_COMMANDS=1" },
		cmake_build_options = {},
		cmake_build_directory = "build/${variant:buildType}",
		cmake_soft_link_compile_commands = true, -- link compile_commands.json to the project root for clangd
		cmake_compile_commands_from_lsp = false,
		cmake_dap_configuration = {
			name = "cpp",
			type = "codelldb",
			request = "launch",
			stopOnEntry = false,
			runInTerminal = true,
			console = "integratedTerminal",
		},
		cmake_executor = {
			name = "overseer",
			opts = {},
			default_opts = {
				overseer = {
					new_task_opts = {},
					on_new_task = function()
						require("overseer").open({ enter = false, direction = "bottom" })
					end,
				},
			},
		},
		cmake_runner = { name = "terminal", opts = {}, default_opts = {} },
		cmake_notifications = {
			runner = { enabled = true },
			executor = { enabled = true },
			spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" },
			refresh_rate_ms = 100,
		},
	},
}
