---Gắn keymap `<Plug>` của yanky cho các mode.
---@param mode string|string[]
---@param lhs string
---@param plug string Tên mapping `<Plug>(...)` của yanky
---@param desc string
---@return LazyKeysSpec
local function map(mode, lhs, plug, desc)
  return { lhs, plug, mode = mode, desc = desc }
end

---@type LazyKeysSpec[]
local keys = {
  -- Yank + put (thay thế y/p/P mặc định để yanky ghi lại lịch sử)
  map({ "n", "x" }, "y", "<Plug>(YankyYank)", "Yank (yanky)"),
  map({ "n", "x" }, "p", "<Plug>(YankyPutAfter)", "Put after"),
  map({ "n", "x" }, "P", "<Plug>(YankyPutBefore)", "Put before"),
  map({ "n", "x" }, "gp", "<Plug>(YankyGPutAfter)", "Put after, cursor sau text"),
  map({ "n", "x" }, "gP", "<Plug>(YankyGPutBefore)", "Put before, cursor sau text"),

  -- Cycle qua lịch sử ngay sau khi put
  map("n", "<c-p>", "<Plug>(YankyPreviousEntry)", "Yank ring: previous"),
  map("n", "<c-n>", "<Plug>(YankyNextEntry)", "Yank ring: next"),

  -- Put theo dòng và tự indent
  map("n", "]p", "<Plug>(YankyPutIndentAfterLinewise)", "Put indent after (linewise)"),
  map("n", "[p", "<Plug>(YankyPutIndentBeforeLinewise)", "Put indent before (linewise)"),

  -- Lịch sử
  { "<leader>fy", "<cmd>YankyRingHistory<cr>", mode = { "n", "x" }, desc = "Yank history" },
}

---@type LazySpec
return {
  {
    "gbprod/yanky.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-telescope/telescope.nvim" },
    keys = keys,
    ---@type table
    opts = {
      ring = {
        history_length = 100,
        storage = "shada", -- "shada" | "sqlite" | "memory"
        sync_with_numbered_registers = true,
        cancel_event = "update",
        ignore_registers = { "_" },
      },
      system_clipboard = { sync_with_ring = true },
      highlight = { on_put = true, on_yank = true, timer = 200 },
      preserve_cursor_position = { enabled = true },
      picker = {
        telescope = { use_default_mappings = true },
      },
    },
    ---@param _ table
    ---@param opts table
    config = function(_, opts)
      require("yanky").setup(opts)
      pcall(require("telescope").load_extension, "yank_history")
    end,
  },
}
