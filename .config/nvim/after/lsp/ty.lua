---@type vim.lsp.Config
return {
    capabilities = {
        textDocument = {
            completion = {
                completionItem = {
                    -- ty omits labelDetails (so no type in the menu column)
                    -- and appends "(import ...)" to the label instead
                    labelDetailsSupport = false,
                },
            },
        },
    },
}
