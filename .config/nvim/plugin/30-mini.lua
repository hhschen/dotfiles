local now, now_if_args, later = Config.now, Config.now_if_args, Config.later

now(function()
    require('mini.icons').setup()
    later(MiniIcons.mock_nvim_web_devicons)
    later(function() MiniIcons.tweak_lsp_kind('replace') end)
end)

now_if_args(function()
    require('mini.files').setup({
        mappings = {
            go_in       = '<cr>',
            go_in_plus  = 'l',
            go_out      = '-',
            go_out_plus = 'h',
        },
    })
end)

now_if_args(function()
    -- Show items without kind as blank instead of literal 'Unknown'
    vim.lsp.protocol.CompletionItemKind[0] = ' '

    local process_items_opts = { kind_priority = { Text = -1, Snippet = 99 } }
    local process_items = function(items, base)
        for _, item in ipairs(items) do
            item.kind = item.kind or 0
        end
        return MiniCompletion.default_process_items(items, base, process_items_opts)
    end


    require('mini.completion').setup({
        lsp_completion = {
            source_func = 'omnifunc',
            auto_setup = false,
            process_items = process_items,
        },
    })

    local on_attach = function(ev)
        vim.bo[ev.buf].omnifunc = 'v:lua.MiniCompletion.completefunc_lsp'
    end
    Config.new_autocmd('LspAttach', nil, on_attach, "Set 'omnifunc'")

    vim.lsp.config('*', { capabilities = MiniCompletion.get_lsp_capabilities() })
end)

later(function() require('mini.pick').setup() end)
later(function() require('mini.extra').setup() end)
later(function() require('mini.pairs').setup({ modes = { command = true } }) end)
later(function() require('mini.surround').setup() end)
