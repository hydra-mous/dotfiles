---Tạo keymap cho một motion của nvim-spider.
---@param lhs "w"|"e"|"b"|"ge"
---@return LazyKeysSpec
local function motion(lhs)
  return {
    lhs,
    function() require("spider").motion(lhs) end,
    mode = { "n", "o", "x" },
    desc = "Spider " .. lhs,
  }
end

---@type LazySpec
return {
  {
    "chrisgrieser/nvim-spider",
    keys = { motion("w"), motion("e"), motion("b"), motion("ge") },
    ---@type table
    opts = {
      skipInsignificantPunctuation = true, -- bỏ qua dấu câu "vô nghĩa" như `;` `,` khi nhảy
      consistentOperatorPending = false, -- true: `cw`/`dw` hoạt động giống `w` thường
      subwordMovement = true, -- nhận biết camelCase / snake_case
      customPatterns = {},
    },
  },
}
