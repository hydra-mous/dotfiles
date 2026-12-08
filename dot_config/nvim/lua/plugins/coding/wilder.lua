---@type LazySpec
return {
	"gelguy/wilder.nvim",
    enabled = false,
	event = "CmdlineEnter",
	dependencies = {
		"romgrk/fzy-lua-native", -- fuzzy filter viết bằng lua, không cần python
	},
	config = function()
		local wilder = require("wilder")

		wilder.setup({
			modes = { ":", "/", "?" },
			next_key = "<Tab>",
			previous_key = "<S-Tab>",
			accept_key = "<Down>",
			reject_key = "<Up>",
		})

		-- Pipeline cho từng chế độ
		wilder.set_option("pipeline", {
			wilder.branch(
				-- Lệnh `:`: file + lệnh, fuzzy
				wilder.cmdline_pipeline({
					language = "vim",
					fuzzy = 1,
					fuzzy_filter = wilder.lua_fzy_filter(),
				}),
				-- Tìm kiếm `/` và `?`
				wilder.search_pipeline()
			),
		})

		---@return table highlighter
		local function make_highlighter()
			return wilder.basic_highlighter()
		end

		-- Popup menu nổi cho `:`, wildmenu một dòng cho `/` và `?`
		wilder.set_option(
			"renderer",
			wilder.renderer_mux({
				[":"] = wilder.popupmenu_renderer(wilder.popupmenu_border_theme({
					border = "rounded",
					highlighter = make_highlighter(),
					highlights = { accent = "Special" },
					left = { " ", wilder.popupmenu_devicons() },
					right = { " ", wilder.popupmenu_scrollbar() },
					max_height = "30%",
					min_width = "40%",
				})),
				["/"] = wilder.wildmenu_renderer({
					highlighter = make_highlighter(),
				}),
			})
		)
	end,
}
