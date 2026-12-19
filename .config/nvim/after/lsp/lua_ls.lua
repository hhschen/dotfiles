---@type vim.lsp.Config
return {
    on_attach = function(client)
        client.server_capabilities.completionProvider.triggerCharacters =
        { '.', ':', '#', '(' }
    end,
    settings = {
        Lua = {
            completion = {
                callSnippet = "Replace",
            },
            runtime = { version = 'LuaJIT', path = vim.split(package.path, ';') },
            workspace = {
                ignoreSubmodules = true,
            },
            diagnostics = {
                -- Don't analyze whole workspace, as it consumes too much CPU and RAM
                workspaceDelay = -1,
            },
        },
    },
}
