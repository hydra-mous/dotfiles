return {
	"nvim-neorg/neorg",
	lazy = false,
	version = "*",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-telescope/telescope.nvim",
		"nvim-neorg/neorg-telescope",
	},
	keys = {
		{ "<leader>nn", "<cmd>Neorg index<cr>", desc = "[NEORG]: Index" },
		{ "<leader>nj", "<cmd>Neorg journal today<cr>", desc = "[NEORG]: Journal today" },
		{ "<leader>nr", "<cmd>Neorg return<cr>", desc = "[NEORG]: Return" },
		{ "<leader>nF", "<cmd>Telescope neorg find_norg_files<cr>", desc = "Neorg: find files" },
		{ "<leader>nh", "<cmd>Telescope neorg search_headings<cr>", desc = "Neorg: search headings" },
		{ "<leader>nl", "<cmd>Telescope neorg insert_link<cr>", ft = "norg", desc = "Neorg: insert link" },
	},
	---@type neo.configuration.user
	opts = {
		load = {
			["core.defaults"] = {},
			["core.concealer"] = { config = { icon_preset = "diamond" } },
			["core.dirman"] = {
				config = {
					workspaces = {
						notes = "~/Notes/neorg",
						user_notes = "~/Notes/user",
					},
					default_workspace = "notes",
				},
			},
			["core.completion"] = { config = { engine = "nvim-cmp" } },
			["core.journal"] = { config = { strategy = "flat" } },
			["core.integrations.telescope"] = {},
		},
	},
}
