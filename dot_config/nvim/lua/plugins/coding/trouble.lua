return {
	{
		"folke/trouble.nvim",
		enabled = true,
		lazy = false,
		cmd = { "Trouble" },
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons",
		},
		opts = {
			auto_close = false,
			auto_open = false,
			auto_preview = true,
			auto_refresh = true,
			auto_jump = false,
			focus = false,
			restore = true,
			follow = true,
			indent_guides = true,
			max_items = 200,
			multiline = true,
			pinned = false,
			warn_no_results = false,
			open_no_results = true,

			win = {
				type = "split",
				position = "bottom",
				size = 14,
			},
			preview = {
				type = "main",
				scratch = true,
			},

			modes = {
				buffer_diagnostics = {
					mode = "diagnostics",
					filter = { buf = 0 },
					desc = "Buffer Diagnostics",
				},

				error_diagnostics = {
					mode = "diagnostics",
					filter = {
						severity = 1,
					},
					desc = "Error diagnostics",
				},

				symbols = {
					mode = "lsp_document_symbols",
					focus = false,
					win = {
						position = "right",
						size = 40,
						filter = {
							["not"] = { ft = "lua", kind = "Package" },
							any = {
								ft = { "help", "markdown" },
								kind = {
									"Class",
									"Constructor",
									"Enum",
									"Field",
									"Function",
									"Interface",
									"Method",
									"Module",
									"Namespace",
									"Property",
									"Struct",
									"Trait",
								},
							},
						},
					},
				},

				lsp_sidebar = {
					mode = "lsp",
					focus = false,
					win = { position = "right", size = 40 },
				},
			},
		},

		keys = {
			{ "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Workspace Diagnostics" },
			{ "<leader>xX", "<cmd>Trouble buffer_diagnostics toggle<cr>", desc = "Buffer Diagnostics" },
			{ "<leader>xe", "<cmd>Trouble error_diagnostics toggle<cr>", desc = "Error Diagnostics" },

			{ "<leader>xs", "<cmd>Trouble symbols toggle<cr>", desc = "Symbol Diagnostics" },
			{ "<leader>xl", "<cmd>Trouble lsp_sidebar toggle<cr>", desc = "Lsp Sidebar Diagnostics" },

			{ "<leader>xL", "<cmd>Trouble loclist toggle<cr>", desc = "Location List" },
			{ "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix List" },
		},
	},
}
