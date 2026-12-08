---@type string[]
local ensure_installed = {
	"angular",
	"arduino",
	"bash",
	"c",
	"c_sharp",
	"cmake",
	"cpp",
	"css",
	"csv",
	"cuda",
	"dart",
	"desktop",
	"dockerfile",
	"elixir",
	"fish",
	"git_config",
	"git_rebase",
	"gitattributes",
	"gitcommit",
	"gitignore",
	"go",
	"gomod",
	"gosum",
	"gotmpl",
	"graphql",
	"html",
	"htmldjango",
	"http",
	"hyprlang",
	"ini",
	"java",
	"javadoc",
	"javascript",
	"json",
	"jsonnet",
	"just",
	"latex",
	"lua",
	"luadoc",
	"luap",
	"markdown",
	"markdown_inline",
	"matlab",
	"nginx",
	"nix",
	"php",
	"php_only",
	"pkl",
	"powershell",
	"prisma",
	"python",
	"qmldir",
	"qmljs",
	"query",
	"r",
	"regex",
	"requirements",
	"ruby",
	"rust",
	"scss",
	"scheme",
	"sql",
	"ssh_config",
	"svelte",
	"swift",
	"toml",
	"tsx",
	"typescript",
	"vim",
	"vimdoc",
	"vue",
	"xcompose",
	"xml",
	"yaml",
	"zsh",
}

return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		branch = "main",
		build = ":TSUpdate",
		cmd = { "TSInstall", "TSInstallFromGrammar", "TSUpdate", "TSUninstall", "TSLog" },

		opts = {
			ensure_installed = ensure_installed,
			auto_install = true,
			highlight = true,
			indent = true,
			fold = true,
		},

		config = function(_, opts)
			local ts = require("nvim-treesitter")

			ts.setup({
				install_dir = vim.fn.stdpath("data") .. "/site",
			})

			local function install_missing(langs)
				local installed = ts.get_installed()
				local missing = vim.tbl_filter(function(lang)
					return not vim.tbl_contains(installed, lang)
				end, langs)

				if #missing > 0 then
					ts.install(missing)
				end
			end

			install_missing(opts.ensure_installed)

			local available = nil ---@type string[]|nil
			local requested = {} ---@type table<string, boolean>

			---Try to install the parser of a language once per session.
			---@param lang string
			local function try_auto_install(lang)
				if requested[lang] then
					return
				end
				requested[lang] = true
				available = available or ts.get_available()
				if vim.tbl_contains(available, lang) then
					ts.install({ lang })
				end
			end

			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("phantom_treesitter", { clear = true }),
				desc = "Enable treesitter highlight, indent and fold",
				---@param ev { buf: integer, match: string }
				callback = function(ev)
					local lang = vim.treesitter.language.get_lang(ev.match)
					if not lang then
						return
					end

					local ok, loaded = pcall(vim.treesitter.language.add, lang)
					if not ok or not loaded then
						if opts.auto_install then
							try_auto_install(lang)
						end
						return
					end

					if opts.highlight then
						pcall(vim.treesitter.start, ev.buf, lang)
					end
					if opts.indent then
						vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
					if opts.fold then
						vim.wo[0][0].foldmethod = "expr"
						vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
					end
				end,
			})

			-- Keep folds open by default
			vim.opt.foldlevelstart = 99
		end,
	},
}
