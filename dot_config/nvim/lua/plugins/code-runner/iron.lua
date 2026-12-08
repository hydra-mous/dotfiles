-- lua/plugins/ui/iron.lua
-- iron.nvim – interactive REPL for multiple languages

--- Pick the first executable from `candidates`, else `fallback`.
---@param candidates string[][]
---@param fallback string[]
---@return string[]
local function pick(candidates, fallback)
	for _, cmd in ipairs(candidates) do
		if vim.fn.executable(cmd[1]) == 1 then
			return cmd
		end
	end
	return fallback
end

---@type LazySpec
return {
	"Vigemus/iron.nvim",
	cmd = {
		"IronRepl",
		"IronRestart",
		"IronFocus",
		"IronHide",
		"IronAttach",
	},
	keys = {
		-- Toggle / manage
		{ "<leader>it", "<cmd>IronRepl<cr>",     desc = "Toggle REPL" },
		{ "<leader>iR", "<cmd>IronRestart<cr>",  desc = "Restart REPL" },
		{ "<leader>iF", "<cmd>IronFocus<cr>",    desc = "Focus REPL" },
		{ "<leader>iH", "<cmd>IronHide<cr>",     desc = "Hide REPL" },

		-- Send (these are bound by iron.core keymaps below)
		{ "<leader>is", mode = { "n", "v" },     desc = "Send motion / selection" },
		{ "<leader>il",                          desc = "Send line" },
		{ "<leader>if",                          desc = "Send file" },
		{ "<leader>ip",                          desc = "Send paragraph" },
		{ "<leader>iu",                          desc = "Send until cursor" },
		{ "<leader>ib",                          desc = "Send code block" },
		{ "<leader>in",                          desc = "Send code block + move" },

		-- Mark & control
		{ "<leader>ik", mode = { "n", "v" },     desc = "Mark motion / visual" },
		{ "<leader>ix",                          desc = "Remove mark" },
		{ "<leader>i<cr>",                       desc = "Send <CR>" },
		{ "<leader>i<space>",                    desc = "Interrupt" },
		{ "<leader>iq",                          desc = "Exit REPL" },
		{ "<leader>ic",                          desc = "Clear REPL" },
	},
	config = function()
		local iron = require("iron.core")
		local view = require("iron.view")
		local common = require("iron.fts.common")

		iron.setup({
			config = {
				-- Always start a fresh REPL
				scratch_repl = true,

				-- Language → command mapping
				repl_definition = {
					sh = {
						command = { "bash" },
					},
					lua = {
						command = pick({
							{ "luajit" },
							{ "lua" },
						}, { "lua" }),
					},
					python = {
						command = pick({
							{ "ipython", "--no-autoindent" },
							{ "python3" },
						}, { "python3" }),
						format = common.bracketed_paste_python,
						block_dividers = { "# %%", "#%%" },
					},
					rust = {
						command = { "evcxr" },
					},
					-- Optional: add more languages here if needed
					-- javascript = { command = { "node" } },
					-- typescript = { command = { "ts-node" } },
				},

				-- Open REPL at the bottom (15 lines high)
				repl_open_cmd = view.bottom(15),
			},

			-- Keymaps that iron.core will create
			keymaps = {
				send_motion              = "<leader>is",
				visual_send              = "<leader>is",
				send_file                = "<leader>if",
				send_line                = "<leader>il",
				send_paragraph           = "<leader>ip",
				send_until_cursor        = "<leader>iu",
				send_code_block          = "<leader>ib",
				send_code_block_and_move = "<leader>in",
				mark_motion              = "<leader>ik",
				mark_visual              = "<leader>ik",
				remove_mark              = "<leader>ix",
				cr                       = "<leader>i<cr>",
				interrupt                = "<leader>i<space>",
				exit                     = "<leader>iq",
				clear                    = "<leader>ic",
			},

			highlight = {
				italic = true,
			},
			ignore_blank_lines = true,
		})
	end,
}
