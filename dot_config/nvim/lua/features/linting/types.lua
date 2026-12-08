---@meta


--- Context of linting buffer -- Ngữ cảnh của buffer đang được lint
--- @class linting.Ctx
--- @field   filename    string      Buffer filepath -- Đường dẫn đầy đủ của buffer
--- @field   dirname     string      Directory storing buffer file -- Thư mục chứa file buffer

--- Buffer Condition -- Điều kiện để buffer có thể chạy linting
--- @alias linting.Condition fun(ctx: linting.Ctx): boolean

--- Buffer Status -- Trạng thái của buffer
--- | "ok"
--- | "unknown"
--- | "missing"
--- | "skipped"
--- @alias linting.Status "ok"|"unknown"|"missing"|"skipped"

--- Module Configuration Linting -- Cấu hình cho Linting
--- @class linting.Config
--- @field linters_by_ft    table<string, string[]>             Filetype -> Danh sách các linters
--- @field conditions       table<string, linting.Condition>    Điều kiện riêng của từng linters
--- @field events           string[]                            Sự kiện kích hoạt linting
--- @field debounce_ms      integer                             Thời gian chờ gộp sự kiện ( ms )
--- @field customize        fun(lint: table)                    Customize Linters -> Tinh chỉnh tham số cho linter
