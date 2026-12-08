---Convert *.ipynb to a plain-text buffer on open and back on save.
---Requires the CLI: `pip install jupytext`.
---Switch PRESET to "markdown" if you do not use quarto.
local PRESET = "quarto"

local presets = {
	quarto = { style = "markdown", output_extension = "qmd", force_ft = "quarto" },
	markdown = { style = "markdown", output_extension = "md", force_ft = "markdown" },
}

---@type LazySpec
return {
	"GCBallesteros/jupytext.nvim",
	lazy = false, -- must hook BufReadCmd for *.ipynb at startup
	opts = presets[PRESET],
}
