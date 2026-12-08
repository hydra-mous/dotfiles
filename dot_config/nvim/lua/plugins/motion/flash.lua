---Gọi một hàm của flash (require lười để không load sớm).
---@param fn "jump"|"treesitter"|"remote"|"treesitter_search"|"toggle"
---@return fun()
local function flash(fn)
  return function() require("flash")[fn]() end
end

---@type LazyKeysSpec[]
local keys = {
  { "gs", mode = { "n", "x", "o" }, flash("jump"), desc = "Flash jump" },
  { "gS", mode = { "n", "x", "o" }, flash("treesitter"), desc = "Flash treesitter (chọn vùng cú pháp)" },
  { "r", mode = "o", flash("remote"), desc = "Remote flash (vd: yr, dr)" },
  { "R", mode = { "o", "x" }, flash("treesitter_search"), desc = "Treesitter search" },
  { "<c-s>", mode = "c", flash("toggle"), desc = "Toggle flash search" },
}

---@type LazySpec
return {
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    keys = keys,
    ---@type Flash.Config
    opts = {
      labels = "asdfghjklqwertyuiopzxcvbnm",
      search = {
        multi_window = true,
        wrap = true,
      },
      jump = {
        autojump = false, -- true: nhảy luôn nếu chỉ có 1 kết quả
        nohlsearch = true,
      },
      modes = {
        char = {
          enabled = true, -- f/t/F/T có nhãn khi lặp lại
          jump_labels = true,
        },
        search = { enabled = false }, -- dùng <c-s> để bật nhãn khi gõ `/`
      },
      prompt = { enabled = true },
    },
  },
}
