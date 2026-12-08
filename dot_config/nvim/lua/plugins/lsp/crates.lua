return {
	"saecki/crates.nvim",
	event = { "BufRead Cargo.toml" },
	opts = function()
		return require("features.rust.crates").opts()
	end,
	config = function(_, opts)
		require("crates").setup(opts)

		local group = vim.api.nvim_create_augroup("rust_crates_keymaps", { clear = true })
		local function attach(buf)
			require("features.rust.crates").attach(buf)
		end

		vim.api.nvim_create_autocmd("BufRead", {
			group = group,
			pattern = "Cargo.toml",
			callback = function(ev)
				attach(ev.buf)
			end,
		})

		-- The buffer that triggered the lazy load is already open
		for _, buf in ipairs(vim.api.nvim_list_bufs()) do
			if vim.fn.fnamemodify(vim.api.nvim_buf_get_name(buf), ":t") == "Cargo.toml" then
				attach(buf)
			end
		end
	end,
}
