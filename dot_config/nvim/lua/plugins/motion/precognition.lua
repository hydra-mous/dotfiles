---@type LazySpec
return {
  {
    "tris203/precognition.nvim",
    event = "VeryLazy",
    ---@type table
    opts = {
      startVisible = false, -- không bật mặc định, tránh rối với showkeys
      showBlankVirtLine = true,
      highlightColor = { link = "Comment" },
      disabled_fts = { "startify", "oil", "lazy" },
    },
    keys = {
      {
        "<leader>up",
        function() require("precognition").toggle() end,
        desc = "Toggle precognition",
      },
      {
        "<leader>uP",
        function() require("precognition").peek() end,
        desc = "Peek motions (tạm thời)",
      },
    },
  },
}
