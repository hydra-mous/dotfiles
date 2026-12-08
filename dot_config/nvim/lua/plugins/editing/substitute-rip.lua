return {
    "chrisgrieser/nvim-rip-substitute",
  cmd = "RipSubstitute",
  keys = {
    {
      "<leader>rs",
      function()
        require("rip-substitute").sub()
      end,
      mode = { "n", "x" },
      desc = "Rip Substitute",
    },
    -- Chỉ trong visual selection
    {
      "<leader>rS",
      function()
        require("rip-substitute").sub({ range = true })
      end,
      mode = "x",
      desc = "Rip Substitute (range)",
    },
  },
  opts = {},
}
