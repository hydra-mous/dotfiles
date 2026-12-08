local opt = vim.opt
local g = vim.g

-----------------------------------------------------------
-- Leader key (nên set sớm)
-----------------------------------------------------------
g.mapleader = " "
g.maplocalleader = " "

-----------------------------------------------------------
-- General
-----------------------------------------------------------
opt.mouse = "a" -- Bật chuột
opt.clipboard = "unnamedplus" -- Dùng system clipboard
opt.swapfile = false -- Không tạo swapfile
opt.backup = false -- Không tạo backup
opt.writebackup = false
opt.undofile = true -- Persistent undo
opt.undolevels = 10000
opt.confirm = true -- Hỏi trước khi thoát khi có thay đổi chưa lưu
opt.updatetime = 250 -- Nhanh hơn cho CursorHold, completion
opt.timeout = true
opt.timeoutlen = 800 -- Thời gian chờ mapping (ms)

-----------------------------------------------------------
-- UI / Appearance
-----------------------------------------------------------
opt.number = true -- Số dòng tuyệt đối
opt.relativenumber = true -- Số dòng tương đối
opt.cursorline = true -- Highlight dòng hiện tại
opt.cursorlineopt = "both" -- Highlight cả number và line
opt.signcolumn = "yes" -- Luôn hiện signcolumn (tránh nhảy text)
opt.colorcolumn = "" -- Cột cảnh báo 80 ký tự
opt.termguicolors = true -- True color
opt.laststatus = 3 -- Global statusline
opt.showmode = false -- Không hiện -- INSERT -- (dùng statusline)
opt.showcmd = true
opt.cmdheight = 1
opt.pumheight = 10 -- Chiều cao popup menu
opt.pumblend = 10 -- Độ trong suốt popup
opt.winblend = 0
opt.scrolloff = 8 -- Giữ 8 dòng trên/dưới cursor
opt.sidescrolloff = 8
opt.wrap = false -- Không wrap dòng
opt.linebreak = true -- Nếu wrap thì ngắt theo từ
opt.list = true -- Hiện ký tự ẩn
opt.listchars = {
	tab = "» ",
	trail = "·",
	nbsp = "␣",
	extends = "›",
	precedes = "‹",
}
opt.fillchars = {
	eob = " ", -- Bỏ ~ ở cuối buffer
	fold = " ",
	foldopen = "▾",
	foldsep = " ",
	foldclose = "▸",
}
opt.shortmess:append("c") -- Giảm message completion
opt.conceallevel = 0 -- Hiện đầy đủ markdown syntax
opt.showmatch = true -- Highlight cặp ngoặc

opt.guicursor = {
	"n-v-c:block", -- Normal, Visual, Command: block
	"i-ci-ve:ver25", -- Insert, Command-line Insert, Visual-exclusive: vertical bar 25%
	"r-cr:hor20", -- Replace, Command-line Replace: underline (horizontal 20%)
	"o:hor50", -- Operator-pending: thicker underline
	"a:blinkwait700-blinkoff400-blinkon250", -- nhấp nháy
}

-----------------------------------------------------------
-- Splits
-----------------------------------------------------------
opt.splitbelow = true -- Split ngang xuống dưới
opt.splitright = true -- Split dọc sang phải
opt.splitkeep = "screen" -- Giữ vị trí màn hình khi split

-----------------------------------------------------------
-- Indentation & Tabs
-----------------------------------------------------------
opt.expandtab = true -- Tab thành space
opt.shiftwidth = 4 -- Số space khi indent
opt.tabstop = 4 -- Độ rộng tab
opt.softtabstop = 4
opt.smartindent = true -- Smart indent
opt.autoindent = true
opt.breakindent = true -- Giữ indent khi wrap

-----------------------------------------------------------
-- Search
-----------------------------------------------------------
opt.ignorecase = true -- Không phân biệt hoa/thường
opt.smartcase = true -- Phân biệt nếu có chữ hoa
opt.hlsearch = true -- Highlight kết quả search
opt.incsearch = true -- Search tức thì
opt.inccommand = "split" -- Preview substitute

-----------------------------------------------------------
-- Completion
-----------------------------------------------------------
opt.completeopt = { "menu", "menuone", "noselect" }
opt.wildmode = "longest:full,full"
opt.wildignore = {
	"*.o",
	"*.obj",
	"*~",
	"*.pyc",
	"*pycache*",
	"node_modules",
	".git",
	".DS_Store",
}

-----------------------------------------------------------
-- Folding
-----------------------------------------------------------
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99 -- Mở hết fold mặc định
opt.foldlevelstart = 99
opt.foldenable = true

-----------------------------------------------------------
-- Performance & Misc
-----------------------------------------------------------
opt.hidden = true -- Cho phép buffer ẩn
opt.history = 1000
opt.lazyredraw = false -- false để mượt hơn với modern terminal
opt.synmaxcol = 300 -- Giới hạn syntax highlight
opt.redrawtime = 1500
opt.ttyfast = true

-----------------------------------------------------------
-- File & Encoding
-----------------------------------------------------------
opt.fileencoding = "utf-8"
opt.encoding = "utf-8"
opt.fileformats = { "unix", "dos", "mac" }
opt.autoread = true -- Tự reload file khi thay đổi bên ngoài

-----------------------------------------------------------
-- Spell (tùy chọn, bật khi cần)
-----------------------------------------------------------
-- opt.spell = true
-- opt.spelllang = { "en", "vi" }

-----------------------------------------------------------
-- Netrw (built-in file explorer) - tắt nếu dùng plugin khác
-----------------------------------------------------------
g.loaded_netrw = 1
g.loaded_netrwPlugin = 1

-----------------------------------------------------------
-- Disable some builtin plugins không cần thiết
-----------------------------------------------------------
local disabled_built_ins = {
	"gzip",
	"zip",
	"zipPlugin",
	"tar",
	"tarPlugin",
	"getscript",
	"getscriptPlugin",
	"vimball",
	"vimballPlugin",
	"2html_plugin",
	"logipat",
	"rrhelper",
	"spellfile_plugin",
	"matchit",
}

for _, plugin in pairs(disabled_built_ins) do
	g["loaded_" .. plugin] = 1
end
