---Custom overseer templates, registered programmatically so they do not
---have to live under `lua/overseer/template/`.
local M = {}

local GCC_ERRORFORMAT = "%f:%l:%c: %t%*[a-z]: %m"

---Directory used as the search start: current buffer's dir, else cwd.
---@return string
local function start_dir()
	local name = vim.api.nvim_buf_get_name(0)
	if name ~= "" then
		return vim.fs.dirname(name)
	end
	return vim.uv.cwd() or "."
end

---Find the directory that contains `marker`, walking upwards.
---@param marker string
---@return string? dir
local function find_root(marker)
	local found = vim.fs.find(marker, { upward = true, path = start_dir(), limit = 1 })[1]
	return found and vim.fs.dirname(found) or nil
end

---@return string
local function current_file()
	return vim.fn.expand("%:p")
end

---Build a one-shot "compile current file then run it" shell script.
---@param compiler string
---@param flags string
---@return string
local function compile_and_run(compiler, flags)
	local out_dir = vim.fn.stdpath("cache") .. "/runner"
	local src = vim.fn.shellescape(current_file())
	local out = vim.fn.shellescape(out_dir .. "/" .. vim.fn.expand("%:t:r"))
	return string.format(
		"mkdir -p %s && %s %s %s -o %s && %s",
		vim.fn.shellescape(out_dir),
		compiler,
		flags,
		src,
		out,
		out
	)
end

---@return table[] definitions
local function definitions()
	local cargo_cond = {
		callback = function()
			return find_root("Cargo.toml") ~= nil
		end,
	}

	---@param sub string
	---@return table
	local function cargo(sub)
		return {
			name = "cargo " .. sub,
			desc = "cargo " .. sub .. " in the nearest crate",
			condition = cargo_cond,
			builder = function()
				return { cmd = { "cargo" }, args = { sub }, cwd = find_root("Cargo.toml"), components = { "default" } }
			end,
		}
	end

	---@param name string
	---@param ft string
	---@param compiler string
	---@param flags string
	---@return table
	local function native(name, ft, compiler, flags)
		return {
			name = name,
			desc = "Compile the current file and run it",
			condition = { filetype = { ft } },
			builder = function()
				return {
					cmd = { "sh" },
					args = { "-c", compile_and_run(compiler, flags) },
					components = {
						"default",
						{ "on_output_quickfix", errorformat = GCC_ERRORFORMAT, open_on_match = true },
					},
				}
			end,
		}
	end

	return {
		cargo("run"),
		cargo("build"),
		cargo("test"),
		cargo("check"),
		cargo("clippy"),
		native("gcc run file", "c", "gcc", "-g -Wall -Wextra"),
		native("g++ run file", "cpp", "g++", "-std=c++20 -g -Wall -Wextra"),
		{
			name = "python run file",
			desc = "Run the current file with python3",
			condition = { filetype = { "python" } },
			builder = function()
				return { cmd = { "python3" }, args = { "-u", current_file() }, components = { "default" } }
			end,
		},
		{
			name = "lua run file",
			desc = "Run the current file with `nvim -l`",
			condition = { filetype = { "lua" } },
			builder = function()
				return { cmd = { "nvim" }, args = { "-l", current_file() }, components = { "default" } }
			end,
		},
		{
			name = "bash run file",
			desc = "Run the current file with bash",
			condition = { filetype = { "sh", "bash" } },
			builder = function()
				return { cmd = { "bash" }, args = { current_file() }, components = { "default" } }
			end,
		},
	}
end

---Register every custom template into overseer.
---@return nil
function M.register()
	local overseer = require("overseer")
	for _, def in ipairs(definitions()) do
		overseer.register_template(def)
	end
end

return M
