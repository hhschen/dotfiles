vim.opt_local.wrap = true
vim.opt_local.linebreak = true
vim.opt_local.breakindent = true

-- Fold with tree-sitter
vim.opt_local.foldmethod = 'expr'
vim.opt_local.foldexpr = 'v:lua.vim.treesitter.foldexpr()'

-- Set markdown-specific surrounding in 'mini.surround'
vim.b.minisurround_config = {
    custom_surroundings = {
        -- Markdown link. Common usage:
        -- `saiwL` + [type/paste link] + <CR> - add link
        -- `sdL` - delete link
        -- `srLL` + [type/paste link] + <CR> - replace link
        L = {
            input = { '%[().-()%]%(.-%)' },
            output = function()
                local link = require('mini.surround').user_input('Link: ')
                return { left = '[', right = '](' .. link .. ')' }
            end,
        },
    },
}
