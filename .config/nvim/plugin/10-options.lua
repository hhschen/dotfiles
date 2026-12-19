vim.g.loaded_node_provider    = 0
vim.g.loaded_perl_provider    = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider    = 0
vim.o.cmdheight               = 0
vim.o.completeitemalign       = 'kind,abbr,menu'
vim.o.completeopt             = 'menuone,noselect,fuzzy'
vim.o.confirm                 = true
vim.o.cursorline              = true
vim.o.cursorlineopt           = 'screenline,number'
vim.o.expandtab               = true
vim.o.fillchars               = 'eob: ,fold:╌'
vim.o.foldlevel               = 10
vim.o.foldtext                = ''
vim.o.grepprg                 = 'rg --vimgrep'
vim.o.ignorecase              = true
vim.o.laststatus              = 3
vim.o.number                  = true
vim.o.pumblend                = 10
vim.o.pumheight               = 10
vim.o.pummaxwidth             = 60
vim.o.relativenumber          = true
vim.o.ruler                   = false
vim.o.scrolloff               = 8
vim.o.shiftround              = true
vim.o.shiftwidth              = 4
vim.o.shortmess               = 'CFOSWIaco'
vim.o.sidescrolloff           = 8
vim.o.smartcase               = true
vim.o.splitbelow              = true
vim.o.splitright              = true
vim.o.statuscolumn            = require('hhschen.ui').statuscolumn
vim.o.statusline              = require('hhschen.ui').statusline
vim.o.swapfile                = false
vim.o.tabstop                 = 4
vim.o.virtualedit             = 'block'
vim.o.wildmode                = 'longest:full,full'
vim.o.winborder               = 'single'
vim.o.wrap                    = false

for _, name in ipairs({
    'gzip', 'tar', 'tarPlugin', 'zip', 'zipPlugin',
    'rplugin', 'tohtml', 'tutor',
}) do
    vim.g['loaded_' .. name] = 1
end

-- UI2
Config.later(function()
    require('vim._core.ui2').enable({
        msg = {
            targets = {
                default = 'msg',
                bufwrite = 'msg', -- "file" written
                echomsg = 'msg', -- notify
                undo = 'msg',  -- :undo / :redo
                lua_print = 'msg', -- print() from Lua
                progress = 'msg', -- LSP progress, etc.
            },
        },
    })
end)

-- Diagnostic
Config.later(function()
    vim.diagnostic.config({
        severity_sort = true,
        signs = {
            text = {
                [vim.diagnostic.severity.ERROR] = ' ',
                [vim.diagnostic.severity.WARN] = ' ',
                [vim.diagnostic.severity.HINT] = '󰌵 ',
                [vim.diagnostic.severity.INFO] = ' ',
            },
        },
    })
end)
