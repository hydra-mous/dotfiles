return {
	"toppair/peek.nvim",
	event = "VeryLazy",
	build = "deno task --quiet build:fast",
	keys = {
		{
			"<leader>np",
			function()
				local peek = require("peek")
				if peek.is_open() then
					peek.close()
				else
					peek.open()
				end
			end,
			ft = "markdown",
			desc = "[NOTE]: Toggle peek preview",
		},
	},
	opts = {
		auto_load = false,
		update_on_change = true,
		app = "browser",
		theme = "dark",
	},
	config = function(_, opts)
		require("peek").setup(opts)
		vim.api.nvim_create_user_command("PeekOpen", function()
			require("peek").open()
		end, {})
		vim.api.nvim_create_user_command("PeekClose", function()
			require("peek").close()
		end, {})
	end,
}
