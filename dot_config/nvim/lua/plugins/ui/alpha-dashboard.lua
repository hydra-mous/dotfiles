-- lua/plugins/ui/alpha.lua
---@type LazySpec
return {
	"goolord/alpha-nvim",
	event = "VimEnter",
	lazy = false,
	priority = 1000,
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")

		dashboard.section.header.val = {
			"",
			" ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
			" ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
			" ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
			" ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
			" ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
			" ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
			"",
		}

		dashboard.section.buttons.val = {
			dashboard.button("f", "  Find file", "<cmd>Telescope find_files<cr>"),
			dashboard.button("n", "  New file", "<cmd>ene | startinsert<cr>"),
			dashboard.button("r", "  Recent files", "<cmd>Telescope oldfiles<cr>"),
			dashboard.button("g", "  Find text", "<cmd>Telescope live_grep<cr>"),
			dashboard.button(
				"c",
				"  Config",
				"<cmd>Telescope find_files cwd=" .. vim.fn.stdpath("config") .. "<cr>"
			),
			-- Session (rmagatti/auto-session)
			dashboard.button("s", "  Restore session", "<cmd>SessionRestore<cr>"),
			dashboard.button("S", "󰁯  Session search", "<cmd>Telescope session-lens search_session<cr>"),
			dashboard.button("l", "󰒲  Lazy", "<cmd>Lazy<cr>"),
			dashboard.button("m", "󱌣  Mason", "<cmd>Mason<cr>"),
			dashboard.button("q", "  Quit", "<cmd>qa<cr>"),
		}

		for _, button in ipairs(dashboard.section.buttons.val) do
			button.opts.hl = "AlphaButtons"
			button.opts.hl_shortcut = "AlphaShortcut"
		end
		dashboard.section.header.opts.hl = "AlphaHeader"
		dashboard.section.buttons.opts.hl = "AlphaButtons"
		dashboard.section.footer.opts.hl = "AlphaFooter"
		dashboard.opts.layout[1].val = 6

		-- -- Không chiếm màn hình nếu đã mở file/dir từ CLI
		-- if vim.fn.argc(-1) > 0 then
		-- 	return
		-- end

		alpha.setup(dashboard.opts)

		vim.api.nvim_create_autocmd("User", {
			pattern = "VeryLazy",
			once = true,
			callback = function()
				local stats = require("lazy").stats()
				local ms = math.floor(stats.startuptime * 100 + 0.5) / 100
				dashboard.section.footer.val = {
					"",
					"⚡ " .. stats.loaded .. "/" .. stats.count .. " plugins in " .. ms .. "ms",
				}
				pcall(vim.cmd.AlphaRedraw)
			end,
		})
	end,
}
