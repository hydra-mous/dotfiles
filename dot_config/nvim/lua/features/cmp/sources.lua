local M = {}

--- Buffers that blink's `buffer` source may read words from.
--- Same as the default (visible windows, no `nofile`), but never `.env*` files,
--- so secrets from a side-by-side .env buffer can't leak into completion.
---@return integer[]
local function safe_bufnrs()
	return vim.iter(vim.api.nvim_list_wins())
		:map(function(win)
			return vim.api.nvim_win_get_buf(win)
		end)
		:filter(function(buf)
			local name = vim.fs.basename(vim.api.nvim_buf_get_name(buf))
			return vim.bo[buf].buftype ~= "nofile" and not name:match("^%.env")
		end)
		:totable()
end

---@module 'blink.cmp'
---@return blink.cmp.SourceConfig
function M.setup()
	return {
		default = { "lsp", "path", "snippets", "buffer", "ripgrep" },
		per_filetype = {
			lua = { inherit_defaults = true, "lazydev" },
			gitcommit = { inherit_defaults = true, "git", "emoji" },
			markdown = { inherit_defaults = true, "git", "emoji", "spell" },
			text = { inherit_defaults = true, "spell" },
			norg = { "neorg", inherit_defaults = true },
		},
		min_keyword_length = 0,
		providers = {
			lsp = {
				-- Keyword typing needs >= 1 char; manual (<C-Space>) and trigger
				-- characters (., :, ...) may show items on an empty prefix.
				min_keyword_length = function(ctx)
					return ctx.trigger.initial_kind == "keyword" and 1 or 0
				end,
				-- Entry filter: drop the noisy "Text" kind.
				transform_items = function(_, items)
					local Text = require("blink.cmp.types").CompletionItemKind.Text
					return vim.tbl_filter(function(item)
						return item.kind ~= Text
					end, items)
				end,
			},

			path = { opts = { show_hidden_files_by_default = true } },

			snippets = {
				score_offset = -3,
				min_keyword_length = 2,
				-- No snippets right after trigger characters like "." or ":".
				should_show_items = function(ctx)
					return ctx.trigger.initial_kind ~= "trigger_character"
				end,
			},

			buffer = {
				score_offset = -5,
				max_items = 5,
				opts = { get_bufnrs = safe_bufnrs },
			},

			lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 },

			ripgrep = {
				name = "Ripgrep",
				module = "blink-ripgrep",
				async = true,
				score_offset = -10,
				opts = {
					prefix_min_len = 4,
					backend = {
						ripgrep = {
							-- Keep secrets out of completion results
							-- (check the plugin README for your version).
							additional_rg_args = {
								"--glob=!.env*",
								"--glob=!*.pem",
								"--glob=!*.key",
								"--glob=!node_modules",
							},
						},
					},
				},
			},

			git = { name = "Git", module = "blink-cmp-git", score_offset = 20 },
			emoji = { name = "Emoji", module = "blink-emoji", score_offset = 15, opts = { insert = true } },
			neorg = {
				name = "neorg", -- must match the nvim-cmp source name registered by neorg
				module = "blink.compat.source",
				score_offset = 3,
			},
			spell = { name = "Spell", module = "blink-cmp-spell", score_offset = -5 },
		},
	}
end

return M
