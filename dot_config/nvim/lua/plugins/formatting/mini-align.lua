---@module "lazy"

---@type LazySpec
return {
	"nvim-mini/mini.align",
	version = false,
	keys = {
		{ "ga", mode = { "n", "x" }, desc = "Align" },
		{ "gA", mode = { "n", "x" }, desc = "Align with preview" },
	},
	---@return table
	opts = function()
		local align = require("mini.align")

		---Patterns whose matches must never be used as split points.
		---Single quotes are included: remove "'.-'" for languages where `'` is not a string quote (Rust lifetimes).
		local string_patterns = { '".-"', "'.-'" }

		---Build a modifier that splits on `pattern` outside of strings.
		---@param pattern string Lua pattern used to split lines
		---@param opts? { first_only?: boolean, exclude_comment?: boolean, justify?: string }
		---  first_only: align only the first match of each line, the rest of the line stays untouched
		---  exclude_comment: also ignore matches inside comments (derived from 'commentstring')
		---@return fun(steps: table, o: table)
		local function modifier(pattern, opts)
			opts = opts or {}
			return function(steps, o)
				o.split_pattern = pattern
				o.justify_side = opts.justify or "left"
				o.merge_delimiter = " "
				table.insert(steps.pre_split, align.gen_step.ignore_split(string_patterns, opts.exclude_comment == true))
				-- filter must come before trim, otherwise the glued parts lose their spaces
				if opts.first_only then
					table.insert(steps.pre_justify, align.gen_step.filter("n == 1"))
				end
				table.insert(steps.pre_justify, align.gen_step.trim("both", "keep"))
			end
		end

		-- Operator characters that may precede `=` (`+=`, `<=`, `!=`, `:=`...) and may follow it (`=>`, `=~`)
		local assign = "[%+%-%*/%.%%|&%^:<>~!]*=+[<>~]*"

		---@type table<string, fun(steps: table, o: table)>
		local modifiers = {
			-- first assignment `=` of each line; ignores `=` in strings and comments
			["="] = modifier(assign, { first_only = true, exclude_comment = true }),
			-- trailing comments: only the first marker, so markers inside the comment text are left alone
			["-"] = modifier("%-%-",    { first_only = true }),                            -- Lua / SQL
			["/"] = modifier("//",      { first_only = true }),                            -- C,                      JS,             Rust, Go
			["#"] = modifier("#",       { first_only = true }),                            -- Python,                 shell,          YAML, TOML
			[":"] = modifier(":",       { first_only = true,    exclude_comment= true }),  -- key: value
			[">"] = modifier("[=%-]+>", { first_only = true,    exclude_comment = true }), -- arrows `->`, `=>`, `-->`
			-- every match of the delimiter (tables / columns)
			["&"] = modifier("&", { exclude_comment= true }),
			["\t"] = modifier("\t", { exclude_comment = true }),
		}

		return {
			mappings = {
				start = "ga",
				start_with_preview = "gA",
			},
			modifiers = modifiers,
			silent = false,
		}
	end,
	---@param _ table
	---@param opts table
	config = function(_, opts)
		require("mini.align").setup(opts)
	end,
}
