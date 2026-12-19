local now_if_args = Config.now_if_args

now_if_args(function()
    vim.pack.add({ 'https://github.com/craftzdog/solarized-osaka.nvim' })
    require('solarized-osaka').setup({
        style = 'vivid',
        on_highlights = function(hl, c)
            hl.PmenuSel = { fg = c.base2, bg = c.base01 }
        end,
    })
    vim.cmd('colorscheme solarized-osaka')
end)


now_if_args(function()
    vim.pack.add({ 'https://github.com/neovim/nvim-lspconfig', })
    vim.lsp.enable({ 'lua_ls' })
end)
