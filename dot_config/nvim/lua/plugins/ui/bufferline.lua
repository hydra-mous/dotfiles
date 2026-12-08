---@module "lazy"

-- lua/plugins/ui/bufferline.lua
--
-- Bufferline with:
--   * a hard cap of MAX_BUFFERS listed buffers, all of them always visible
--   * <A-1> .. <A-9>, <A-0> jump to buffer 1 .. 10 (0 is the 10th buffer)
--   * responsive layout (full / compact / minimal) depending on window width
--   * automatic closing of the least recently used safe buffer when over the cap
--   * reopening of the single most recently closed file
--   * theme-aware look: every color is derived from the active colorscheme,
--     so it follows your theme picker and works on transparent backgrounds

---------------------------------------------------------------------------
-- Constants
---------------------------------------------------------------------------

--- Maximum number of buffers kept open (and shown) at once.
local MAX_BUFFERS = 10

--- Below this many columns we assume the window is minimized and skip re-layout.
local MIN_COLUMNS = 40

--- Columns reserved on the right for the "3/10" counter.
local RIGHT_AREA_WIDTH = 8

--- Filetypes that never count as "real" buffers.
local IGNORED_FILETYPES = { "qf", "help", "snacks_dashboard", "noice" }

---------------------------------------------------------------------------
-- State
---------------------------------------------------------------------------

---@class phantom.ClosedFile
---@field path string Absolute path of the file
---@field cursor integer[] {row, col} (1-based row, 0-based col)

--- The single most recently closed file (nil when there is none).
---@type phantom.ClosedFile?
local last_closed = nil

--- Last time (hrtime) each buffer was entered. Used to pick the LRU victim.
---@type table<integer, integer>
local last_used = {}

--- Layout tier currently applied: "full" | "compact" | "minimal".
---@type string
local current_tier = "full"

---------------------------------------------------------------------------
-- Color helpers
---------------------------------------------------------------------------

--- Read a highlight group without following links.
---@param name string
---@return table
local function hl_get(name)
	return vim.api.nvim_get_hl(0, { name = name, link = false })
end

--- First defined attribute (e.g. "fg") among several highlight groups.
---@param names string[]
---@param attr string
---@return integer?
local function pick_color(names, attr)
	for _, name in ipairs(names) do
		local value = hl_get(name)[attr]
		if value then
			return value
		end
	end
	return nil
end

--- Linear blend of two 0xRRGGBB colors. t = 0 gives `a`, t = 1 gives `b`.
---@param a integer
---@param b integer
---@param t number
---@return integer
local function mix(a, b, t)
	local function channel(shift)
		local ca = bit.band(bit.rshift(a, shift), 255)
		local cb = bit.band(bit.rshift(b, shift), 255)
		return math.floor(ca + (cb - ca) * t + 0.5)
	end
	return bit.lshift(channel(16), 16) + bit.lshift(channel(8), 8) + channel(0)
end

--- Format a 0xRRGGBB integer as "#rrggbb".
---@param color integer
---@return string
local function hex(color)
	return ("#%06x"):format(color)
end

--- Build every bufferline highlight from the active colorscheme.
--- Also defines the extra groups used by the offsets and the counter.
---@return table<string, table>
local function build_highlights()
	local dark = vim.o.background == "dark"
	local normal = hl_get("Normal")
	local transparent = normal.bg == nil

	local base = normal.bg or (dark and 0x1a1b26 or 0xffffff)
	local fg = normal.fg or (dark and 0xc0caf5 or 0x1a1b26)
	local accent = pick_color({ "Function", "Directory", "Special", "Title" }, "fg") or 0x7aa2f7
	local err = pick_color({ "DiagnosticError" }, "fg") or 0xf7768e
	local warn = pick_color({ "DiagnosticWarn" }, "fg") or 0xe0af68
	local info = pick_color({ "DiagnosticInfo" }, "fg") or 0x7dcfff
	local hint = pick_color({ "DiagnosticHint" }, "fg") or 0x1abc9c

	-- Surfaces: the bar is a little darker than the editor, and the active tab
	-- has exactly the editor background so it looks attached to the buffer.
	local fill_bg = transparent and "NONE" or hex(mix(base, 0x000000, dark and 0.30 or 0.06))
	local sel_bg = transparent and "NONE" or hex(base)

	-- Foregrounds for inactive / visible (in another split) / selected tabs.
	local dim = hex(mix(base, fg, 0.45))
	local mid = hex(mix(base, fg, 0.70))
	local sel_fg = hex(fg)
	local border = hex(mix(base, fg, 0.12))

	local bg = { fill_bg, fill_bg, sel_bg }

	---@type table<string, table>
	local hl = {}

	--- Define the inactive / visible / selected trio of a highlight family.
	---@param names string[] Three group names (inactive, visible, selected)
	---@param fgs string[] Three foreground colors
	---@param attrs? table[] Optional per-state extra attributes
	local function trio(names, fgs, attrs)
		for i = 1, 3 do
			hl[names[i]] = vim.tbl_extend(
				"force",
				{ fg = fgs[i], bg = bg[i], bold = false, italic = false },
				attrs and attrs[i] or {}
			)
		end
	end

	hl.fill = { bg = fill_bg }
	hl.trunc_marker = { fg = dim, bg = fill_bg }
	hl.offset_separator = { fg = border, bg = fill_bg }
	hl.group_separator = { fg = border, bg = fill_bg }
	hl.group_label = { fg = hex(accent), bg = fill_bg, bold = true }

	trio({ "background", "buffer_visible", "buffer_selected" }, { dim, mid, sel_fg }, { {}, {}, { bold = true } })
	trio({ "numbers", "numbers_visible", "numbers_selected" }, { dim, mid, hex(accent) }, { {}, {}, { bold = true } })
	trio({ "close_button", "close_button_visible", "close_button_selected" }, { dim, mid, hex(err) })
	trio({ "modified", "modified_visible", "modified_selected" }, { hex(warn), hex(warn), hex(warn) })
	trio(
		{ "duplicate", "duplicate_visible", "duplicate_selected" },
		{ dim, dim, mid },
		{ { italic = true }, { italic = true }, { italic = true } }
	)
	trio(
		{ "pick", "pick_visible", "pick_selected" },
		{ hex(err), hex(err), hex(err) },
		{ { bold = true }, { bold = true }, { bold = true } }
	)
	trio({ "separator", "separator_visible", "separator_selected" }, { border, border, border })
	trio({ "diagnostic", "diagnostic_visible", "diagnostic_selected" }, { dim, mid, sel_fg })

	hl.indicator_visible = { fg = dim, bg = fill_bg }
	hl.indicator_selected = { fg = hex(accent), bg = sel_bg }

	hl.tab = { fg = dim, bg = fill_bg }
	hl.tab_selected = { fg = sel_fg, bg = sel_bg, bold = true }
	hl.tab_separator = { fg = border, bg = fill_bg }
	hl.tab_separator_selected = { fg = border, bg = sel_bg }
	hl.tab_close = { fg = dim, bg = fill_bg }

	-- Diagnostics: tab name and count are tinted by severity.
	local levels = { error = err, warning = warn, info = info, hint = hint }
	for level, color in pairs(levels) do
		local c = hex(color)
		trio({ level, level .. "_visible", level .. "_selected" }, { c, c, c }, { {}, {}, { bold = true } })
		trio({ level .. "_diagnostic", level .. "_diagnostic_visible", level .. "_diagnostic_selected" }, { c, c, c })
	end

	-- Extra groups used outside bufferline's own highlight table.
	vim.api.nvim_set_hl(
		0,
		"PhantomBufferOffset",
		{ fg = accent, bg = fill_bg ~= "NONE" and fill_bg or nil, bold = true }
	)
	vim.api.nvim_set_hl(
		0,
		"PhantomBufferCount",
		{ fg = hex(mix(base, fg, 0.55)), bg = fill_bg ~= "NONE" and fill_bg or nil }
	)
	vim.api.nvim_set_hl(
		0,
		"PhantomBufferCountFull",
		{ fg = warn, bg = fill_bg ~= "NONE" and fill_bg or nil, bold = true }
	)

	return hl
end

---------------------------------------------------------------------------
-- Helpers
---------------------------------------------------------------------------

--- Whether a buffer is a real, listed file that belongs on the bufferline.
---@param buf integer
---@return boolean
local function is_listed_file(buf)
	if not vim.api.nvim_buf_is_valid(buf) or not vim.bo[buf].buflisted then
		return false
	end
	if vim.bo[buf].buftype ~= "" then
		return false
	end
	return not vim.tbl_contains(IGNORED_FILETYPES, vim.bo[buf].filetype)
end

--- Close a buffer safely. Prefers snacks.bufdelete (keeps window layout),
--- falls back to :bdelete.
---@param buf? integer Buffer to close (defaults to the current buffer)
---@return nil
local function close_buf(buf)
	local ok, snacks = pcall(require, "snacks")
	if ok and snacks.bufdelete then
		snacks.bufdelete(buf)
		return
	end
	vim.cmd(buf and ("bdelete " .. buf) or "bdelete")
end

--- Whether a buffer is pinned in bufferline.
--- Uses an internal bufferline API, so it is wrapped in pcall.
---@param buf integer
---@return boolean
local function is_pinned(buf)
	local ok, groups = pcall(require, "bufferline.groups")
	if not ok or not groups._is_pinned then
		return false
	end
	local ok2, res = pcall(groups._is_pinned, { id = buf })
	return ok2 and res == true
end

--- Build the diagnostics indicator text for a tab.
---@param _count integer Total diagnostics count (unused)
---@param _level string Highest severity (unused)
---@param diag table<string, integer> Count per severity ("error", "warning", ...)
---@return string
local function diagnostics_indicator(_count, _level, diag)
	local icons = { error = " ", warning = " ", info = " ", hint = "󰌵 " }
	local parts = {}
	for _, sev in ipairs({ "error", "warning", "info", "hint" }) do
		if diag[sev] then
			table.insert(parts, icons[sev] .. diag[sev])
		end
	end
	return #parts > 0 and (" " .. table.concat(parts, " ")) or ""
end

--- Right-hand counter, e.g. " 3/10 ". Turns warning-colored when the cap is hit.
---@return table[]
local function right_area()
	if current_tier == "minimal" then
		return {}
	end
	local count = #vim.tbl_filter(is_listed_file, vim.api.nvim_list_bufs())
	local group = count >= MAX_BUFFERS and "PhantomBufferCountFull" or "PhantomBufferCount"
	return { { text = (" %d/%d "):format(count, MAX_BUFFERS), link = group } }
end

--- Compute the layout options so that MAX_BUFFERS tabs always fit on one line.
---@return string tier "full" | "compact" | "minimal"
---@return table<string, any> options Overrides for bufferline `options`
local function layout_opts()
	local per = math.floor((vim.o.columns - RIGHT_AREA_WIDTH) / MAX_BUFFERS) - 1

	if per >= 14 then
		return "full",
			{
				tab_size = per,
				max_name_length = per - 6,
				show_buffer_close_icons = true,
				diagnostics = "nvim_lsp",
				name_formatter = nil,
			}
	elseif per >= 8 then
		return "compact",
			{
				tab_size = per,
				max_name_length = per - 4,
				show_buffer_close_icons = false,
				diagnostics = false,
				name_formatter = nil,
			}
	end

	-- Minimal: only the index number and the file icon remain.
	return "minimal",
		{
			tab_size = 5,
			max_name_length = 1,
			show_buffer_close_icons = false,
			diagnostics = false,
			name_formatter = function()
				return ""
			end,
		}
end

--- Build <A-1> .. <A-9>, <A-0> keymaps that jump to buffer 1 .. 10.
---@return LazyKeysSpec[]
local function goto_keys()
	return vim.tbl_map(function(i)
		return {
			("<A-%d>"):format(i % 10),
			function()
				require("bufferline").go_to(i, true)
			end,
			desc = ("Go to buffer %d"):format(i),
		}
	end, vim.fn.range(1, MAX_BUFFERS))
end

---------------------------------------------------------------------------
-- Buffer limit
---------------------------------------------------------------------------

--- If there are more than MAX_BUFFERS listed files, close the least recently
--- used buffer that is safe to close (not current, not modified, not visible,
--- not pinned). Never closes anything when no safe candidate exists.
---@param current integer Buffer that was just entered (never closed)
---@return nil
local function enforce_limit(current)
	if vim.g.phantom_restoring then
		return
	end

	local bufs = vim.tbl_filter(is_listed_file, vim.api.nvim_list_bufs())
	if #bufs <= MAX_BUFFERS then
		return
	end

	local candidates = vim.tbl_filter(function(b)
		return b ~= current and not vim.bo[b].modified and vim.fn.bufwinid(b) == -1 and not is_pinned(b)
	end, bufs)

	table.sort(candidates, function(a, b)
		return (last_used[a] or 0) < (last_used[b] or 0)
	end)

	local victim = candidates[1]
	if not victim then
		vim.notify(("More than %d buffers open and none can be closed safely"):format(MAX_BUFFERS), vim.log.levels.WARN)
		return
	end

	local name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(victim), ":t")
	last_used[victim] = nil
	close_buf(victim)
	vim.notify(("Closed %s (buffer limit: %d)"):format(name, MAX_BUFFERS), vim.log.levels.INFO)
end

---------------------------------------------------------------------------
-- Reopen last closed
---------------------------------------------------------------------------

--- Remember a buffer that is about to be deleted, if it is a real file.
---@param buf integer
---@return nil
local function remember_closed(buf)
	if vim.bo[buf].buftype ~= "" or vim.tbl_contains(IGNORED_FILETYPES, vim.bo[buf].filetype) then
		return
	end
	local path = vim.api.nvim_buf_get_name(buf)
	if path == "" or vim.fn.filereadable(path) == 0 then
		return
	end

	local ok, mark = pcall(vim.api.nvim_buf_get_mark, buf, '"')
	local cursor = (ok and mark[1] > 0) and mark or { 1, 0 }
	last_closed = { path = path, cursor = { cursor[1], cursor[2] } }
end

--- Reopen the single most recently closed file and restore its cursor.
---@return nil
local function reopen_last_closed()
	if not last_closed then
		vim.notify("No recently closed file", vim.log.levels.INFO)
		return
	end

	local target = last_closed
	last_closed = nil

	if vim.fn.filereadable(target.path) == 0 then
		vim.notify("File no longer exists: " .. target.path, vim.log.levels.WARN)
		return
	end

	vim.cmd("edit " .. vim.fn.fnameescape(target.path))
	pcall(vim.api.nvim_win_set_cursor, 0, target.cursor)
	vim.cmd("normal! zz")
end

---------------------------------------------------------------------------
-- Plugin spec
---------------------------------------------------------------------------

---@type LazySpec
return {
	"akinsho/bufferline.nvim",
	version = "*",
	event = "VeryLazy",
	dependencies = { "nvim-tree/nvim-web-devicons" },

	keys = function()
		---@type LazyKeysSpec[]
		local static = {
			{ "<S-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "Previous buffer" },
			{ "<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },
			{ "<leader>bp", "<cmd>BufferLineTogglePin<cr>", desc = "Pin / unpin buffer" },
			{ "<leader>bP", "<cmd>BufferLineGroupClose ungrouped<cr>", desc = "Close unpinned buffers" },
			{ "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other buffers" },
			{ "<leader>br", "<cmd>BufferLineCloseRight<cr>", desc = "Close buffers to the right" },
			{ "<leader>bl", "<cmd>BufferLineCloseLeft<cr>", desc = "Close buffers to the left" },
			{ "<leader>bj", "<cmd>BufferLinePick<cr>", desc = "Pick buffer" },
			{ "<leader>bx", "<cmd>BufferLinePickClose<cr>", desc = "Pick buffer to close" },
			{ "<leader>bs", "<cmd>BufferLineSortByDirectory<cr>", desc = "Sort buffers by directory" },
			{
				"<leader>bd",
				function()
					close_buf()
				end,
				desc = "Close current buffer",
			},
			{ "<leader>bu", reopen_last_closed, desc = "Reopen last closed file" },
		}
		return vim.list_extend(static, goto_keys())
	end,

	---@type bufferline.UserConfig
	opts = {
		options = {
			mode = "buffers", --- "buffer" | "tabs"
			themable = true,
			-- 1..9, then 0 for the 10th buffer, matching the <A-n> keymaps.
			numbers = function(o)
				return o.ordinal == MAX_BUFFERS and "0" or tostring(o.ordinal)
			end,
			close_command = function(n)
				close_buf(n)
			end,
			right_mouse_command = function(n)
				close_buf(n)
			end,
			diagnostics = "nvim_lsp",
			diagnostics_update_in_insert = false,
			diagnostics_indicator = diagnostics_indicator,
			-- A thin accent bar on the left edge of the active tab.
			indicator = { style = "icon", icon = "▎" },
			buffer_close_icon = "󰅖",
			modified_icon = "●",
			close_icon = "",
			left_trunc_marker = "",
			right_trunc_marker = "",
			color_icons = true,
			truncate_names = true,
			separator_style = "thin",
			show_buffer_icons = true,
			show_close_icon = false,
			show_duplicate_prefix = true,
			always_show_bufferline = false,
			move_wraps_at_ends = true,
			-- Keep tab numbers stable: new buffers always go to the end.
			sort_by = "insert_at_end",
			-- Equal-width tabs so all MAX_BUFFERS fit exactly.
			enforce_regular_tabs = true,
			custom_filter = is_listed_file,
			custom_areas = { right = right_area },
			-- Leave room for sidebars so tabs do not draw over them.
			offsets = {
				{
					filetype = "neo-tree",
					text = "  Explorer",
					text_align = "left",
					separator = true,
					highlight = "PhantomBufferOffset",
				},
				{
					filetype = "NvimTree",
					text = "  Explorer",
					text_align = "left",
					separator = true,
					highlight = "PhantomBufferOffset",
				},
				{ filetype = "snacks_layout_box", text = "", separator = true, highlight = "PhantomBufferOffset" },
				{
					filetype = "DiffviewFiles",
					text = "  Diff",
					text_align = "left",
					separator = true,
					highlight = "PhantomBufferOffset",
				},
			},
		},
	},

	---@param _ LazyPlugin
	---@param opts bufferline.UserConfig
	config = function(_, opts)
		---@type string?
		local applied_tier

		--- (Re)apply setup. Without `force`, it only runs when the layout tier changes.
		---@param force? boolean
		local function apply(force)
			local tier, layout = layout_opts()
			if not force and tier == applied_tier then
				return
			end
			applied_tier = tier
			current_tier = tier
			require("bufferline").setup(
				vim.tbl_deep_extend("force", opts, { options = layout, highlights = build_highlights() })
			)
		end
		apply(true)

		local group = vim.api.nvim_create_augroup("phantom_bufferline", { clear = true })
		local timer = assert(vim.uv.new_timer())

		-- Debounced re-layout on resize; ignored when the window looks minimized.
		vim.api.nvim_create_autocmd("VimResized", {
			group = group,
			callback = function()
				timer:stop()
				timer:start(
					100,
					0,
					vim.schedule_wrap(function()
						if vim.o.columns >= MIN_COLUMNS then
							apply()
						end
					end)
				)
			end,
		})

		-- Rebuild colors whenever the colorscheme or background changes
		-- (scheduled so it runs after bufferline's own ColorScheme handler).
		vim.api.nvim_create_autocmd("ColorScheme", {
			group = group,
			callback = function()
				vim.schedule(function()
					apply(true)
				end)
			end,
		})
		vim.api.nvim_create_autocmd("OptionSet", {
			group = group,
			pattern = "background",
			callback = function()
				vim.schedule(function()
					apply(true)
				end)
			end,
		})
		-- Track usage and enforce the buffer cap (not during startup / restore).
		vim.api.nvim_create_autocmd("BufEnter", {
			group = group,
			callback = function(ev)
				if vim.v.vim_did_enter == 0 or not is_listed_file(ev.buf) then
					return
				end
				last_used[ev.buf] = vim.uv.hrtime()
				vim.schedule(function()
					enforce_limit(ev.buf)
				end)
			end,
		})

		-- Remember the closed file (only the latest one) and clean up bookkeeping.
		vim.api.nvim_create_autocmd("BufDelete", {
			group = group,
			callback = function(ev)
				remember_closed(ev.buf)
				last_used[ev.buf] = nil
				vim.schedule(function()
					pcall(vim.cmd.redrawtabline)
				end)
			end,
		})

		-- Keep the "n/10" counter fresh.
		vim.api.nvim_create_autocmd("BufAdd", {
			group = group,
			callback = function()
				vim.schedule(function()
					pcall(vim.cmd.redrawtabline)
				end)
			end,
		})
	end,
}
