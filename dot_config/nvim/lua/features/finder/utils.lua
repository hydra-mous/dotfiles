local M = {}

local uv = vim.uv

---Check that the cwd is a real project folder, not `$HOME` or `/`.
---@return boolean
function M.cwd_is_safe()
    local cwd = vim.fs.normalize(vim.fn.getcwd())
    local home = vim.fs.normalize(uv.os_homedir() or "")

    if cwd == home or cwd == "/" then
        vim.notify(
            "Finder: Refusing to search '" .. cwd .. "'. Open nvim inside a project folder !",
            vim.log.levels.WARN
        )
        return false
    end
    return true
end

---@param fn fun(...): any
---@return fun(...): any
function M.guarded(fn)
    return function(...)
        if M.cwd_is_safe() then
            return fn(...)
        end
    end
end


return M
