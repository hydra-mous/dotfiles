---Gắn keymap gọi một hàm của substitute.nvim (require lười để không load sớm).
---@param mode string|string[]
---@param lhs string
---@param mod string Module con, ví dụ `"substitute"` hoặc `"substitute.range"`
---@param fn string Tên hàm trong module
---@param desc string
---@return LazyKeysSpec
local function map(mode, lhs, mod, fn, desc)
  return {
    lhs,
    function() require(mod)[fn]() end,
    mode = mode,
    desc = desc,
  }
end

---@type LazyKeysSpec[]
local keys = {
  -- Substitute
  map("n", "s", "substitute", "operator", "Substitute (motion)"),
  map("n", "ss", "substitute", "line", "Substitute line"),
  map("n", "S", "substitute", "eol", "Substitute to end of line"),
  map("x", "s", "substitute", "visual", "Substitute selection"),

  -- Exchange (hoán đổi hai vùng)
  map("n", "sx", "substitute.exchange", "operator", "Exchange (motion)"),
  map("n", "sxx", "substitute.exchange", "line", "Exchange line"),
  map("x", "X", "substitute.exchange", "visual", "Exchange selection"),
  map("n", "sxc", "substitute.exchange", "cancel", "Cancel exchange"),

  -- Range (thay thế kiểu :s theo motion)
  map("n", "<leader>rr", "substitute.range", "operator", "Replace in range (motion)"),
  map("x", "<leader>rr", "substitute.range", "visual", "Replace in range (visual)"),
  map("n", "<leader>rw", "substitute.range", "word", "Replace word in range"),
}

---@type LazySpec
return {
  {
    "gbprod/substitute.nvim",
    dependencies = { "gbprod/yanky.nvim" },
    keys = keys,
    ---@param _ table
    ---@param _opts table
    config = function()
      require("substitute").setup({
        -- Tích hợp với yanky: nội dung bị thay cũng vào lịch sử yank
        on_substitute = require("yanky.integration").substitute(),
        highlight_substituted_text = { enabled = true, timer = 200 },
        preserve_cursor_position = true,
        yank_substituted_text = false, -- true: nội dung bị thay thế được yank lại
        exchange = { use_esc_to_cancel = true },
      })
    end,
  },
}
