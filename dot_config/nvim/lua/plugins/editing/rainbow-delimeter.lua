return {
  "HiPhish/rainbow-delimiters.nvim",
  event = "VeryLazy",
    enabled = false,
  config = function()
    require("rainbow-delimiters.setup").setup()
  end,
}
