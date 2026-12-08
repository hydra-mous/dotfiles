-- lua/plugins/ui/which-key.lua
-- which-key.nvim v3 – polished UI + semantic glyphs

local n, nv = "n", { "n", "v" }

--- Helper: tạo icon spec sạch sẽ
---@param icon string
---@param color string
---@return { icon: string, color: string }
local function ic(icon, color)
	return { icon = icon, color = color }
end

--- Leader groups (glyphs đã chuyển sang hình thật)
---@type table[]
local groups = {
	-- Core
	{ "<leader>b", group = "Buffer", icon = ic("󰈔 ", "cyan") },
	{ "<leader>c", group = "Code Actions", icon = ic(" ", "orange"), mode = nv },
	{ "<leader>C", group = "Comments", icon = ic("󰅺 ", "cyan"), mode = nv },
	{ "<leader>d", group = "Debug", icon = ic("󰃤 ", "red") },
	{ "<leader>e", group = "Editing Support", icon = ic("󰏫 ", "red") },
	{ "<leader>f", group = "Find / Grep", icon = ic(" ", "green") },
	{ "<leader>g", group = "GitHub", icon = ic("󰊢 ", "orange"), mode = nv },
	{ "<leader>h", group = "DevDocs", icon = ic("󰈙 ", "green"), mode = nv },
	{ "<leader>i", group = "REPL / Iron", icon = ic(" ", "yellow") },
	{ "<leader>j", group = "Notebook / Quarto", icon = ic("󰏖 ", "cyan") },
	{ "<leader>m", group = "Minimap", icon = ic("󰕰 ", "grey") },
	{ "<leader>n", group = "Noice", icon = ic("󰍡 ", "purple") },
	{ "<leader>o", group = "Overseer / Otter", icon = ic("󰑮 ", "yellow") },
	{ "<leader>O", group = "Obsidian", icon = ic(" ", "purple") },
	{ "<leader>r", group = "Run Code", icon = ic(" ", "red") },
	{ "<leader>R", group = "Rust", icon = ic(" ", "cyan") },
	{ "<leader>s", group = "Search / Replace", icon = ic("󰛔 ", "cyan"), mode = nv },
	{ "<leader>t", group = "Testing", icon = ic("󰙨 ", "green") },
	{ "<leader>u", group = "UI", icon = ic("󰉼 ", "purple") },
	{ "<leader>w", group = "Windows", icon = ic(" ", "azure"), proxy = "<c-w>" },
	{ "<leader>x", group = "Diagnostics", icon = ic("󱖫 ", "yellow") },
	{ "<leader><tab>", group = "Tabs", icon = ic("󰓩 ", "grey") },

	-- Navigation groups
	{ "[", group = "Prev", mode = n },
	{ "]", group = "Next", mode = n },
	{ "g", group = "Goto", mode = nv },
	{ "gs", group = "Surround", mode = nv },
	{ "z", group = "Fold / Spell", mode = n },
}

--- Mappings ẩn (noise)
---@return table[]
local function hidden_keys()
	local lhs = {
		"<leader><leader>",
		"<leader><left>",
		"<leader><right>",
		"<leader><up>",
		"<leader><down>",
	}
	for i = 1, 9 do
		lhs[#lhs + 1] = "<leader>" .. i
	end
	return vim.tbl_map(function(key)
		return { key, hidden = true }
	end, lhs)
end

--- Extra specs từ feature modules (optional)
---@return table[]
local function feature_specs()
	local specs = {}
	for _, name in ipairs({ "features.finder.keymaps" }) do
		local ok, mod = pcall(require, name)
		if ok and type(mod) == "table" and mod.which_key then
			vim.list_extend(specs, mod.which_key)
		end
	end
	return specs
end

---@type LazySpec
return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Buffer local keymaps (which-key)",
		},
		{
			"<c-w><space>",
			function()
				require("which-key").show({ keys = "<c-w>", loop = true })
			end,
			desc = "Window hydra mode",
		},
	},
	---@type wk.Opts
	opts = function()
		local spec = {}
		vim.list_extend(spec, groups)
		vim.list_extend(spec, hidden_keys())
		vim.list_extend(spec, feature_specs())

		return {
			-- Preset đẹp + hiện đại
			preset = "helix",

			-- Delay mượt hơn
			delay = function(ctx)
				return ctx.plugin and 0 or 180
			end,

			expand = 1, -- tự expand group nhỏ
			sort = { "local", "order", "group", "alphanum", "mod" },

			-- Window đẹp hơn
			win = {
				border = "rounded",
				padding = { 1, 2 },
				title = true,
				title_pos = "center",
				wo = {
					winblend = 10, -- nhẹ nhàng
				},
			},

			-- Layout rõ ràng
			layout = {
				width = { min = 24, max = 42 },
				spacing = 4,
			},

			plugins = {
				marks = true,
				registers = true,
				spelling = { enabled = true, suggestions = 20 },
				presets = {
					operators = true,
					motions = true,
					text_objects = true,
					windows = true,
					nav = true,
					z = true,
					g = true,
				},
			},

			icons = {
				breadcrumb = "»",
				separator = "➜",
				group = "+",
				ellipsis = "…",
				mappings = true,
				colors = true, -- dùng màu từ mini.icons / WhichKeyIcon*

				-- Fallback rules (khi keymap không có icon riêng)
				rules = {
					{ pattern = "format", icon = " ", color = "cyan" },
					{ pattern = "toggle", icon = " ", color = "yellow" },
					{ pattern = "find", icon = " ", color = "green" },
					{ pattern = "search", icon = " ", color = "green" },
					{ pattern = "buffer", icon = "󰈔 ", color = "cyan" },
					{ pattern = "window", icon = " ", color = "azure" },
					{ pattern = "diagnostic", icon = "󱖫 ", color = "yellow" },
					{ pattern = "debug", icon = "󰃤 ", color = "red" },
					{ pattern = "code", icon = " ", color = "orange" },
					{ pattern = "git", icon = "󰊢 ", color = "orange" },
					{ pattern = "test", icon = "󰙨 ", color = "green" },
				},
			},

			show_help = true,
			show_keys = true,

			disable = {
				ft = { "TelescopePrompt", "oil_preview", "fff", "snacks_picker_input" },
				bt = {},
			},

			spec = spec,
		}
	end,
}
