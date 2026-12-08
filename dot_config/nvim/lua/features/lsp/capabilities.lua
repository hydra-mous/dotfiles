local M = {}

---@return lsp.ClientCapabilities
function M.get()
    local caps = vim.lsp.protocol.make_client_capabilities()

    local ok, blink = pcall(require, "blink.cmp")
    if ok then 
        caps = blink.get_lsp_capabilities({}, true)
    end

    caps.textDocument.foldingRange = {
        dynamicRegistration = false,
        lineFoldingOnly = true,
    }

    return caps
end

return M
