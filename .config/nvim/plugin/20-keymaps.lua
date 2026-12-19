-- Leader keys
vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'

local function map(mappings)
    for _, entry in ipairs(mappings) do
        vim.keymap.set(entry.mode or 'n', entry[1], entry[2], {
            desc = entry.desc,
            silent = entry.silent ~= false,
            remap = entry.remap,
            expr = entry.expr,
            nowait = entry.nowait,
        })
    end
end

map({
    { 'j',          "v:count == 0 ? 'gj' : 'j'",                                     desc = 'Down',                 mode = { 'n', 'x' },      expr = true },
    { 'k',          "v:count == 0 ? 'gk' : 'k'",                                     desc = 'Up',                   mode = { 'n', 'x' },      expr = true },
    { 'n',          "'Nn'[v:searchforward].'zv'",                                    desc = 'Next Search Result',   mode = { 'n', 'x', 'o' }, expr = true },
    { 'N',          "'nN'[v:searchforward].'zv'",                                    desc = 'Prev Search Result',   mode = { 'n', 'x', 'o' }, expr = true },
    { 'gy',         '"+y',                                                           desc = 'Yank to Clipboard',    mode = { 'n', 'x' } },
    { 'gp',         '"+p',                                                           desc = 'Paste from Clipboard', mode = { 'n', 'x' } },
    { '<A-j>',      "<cmd>execute 'move .+' . v:count1<cr>==",                       desc = 'Move Line Down',       mode = 'n' },
    { '<A-k>',      "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==",                 desc = 'Move Line Up',         mode = 'n' },
    { '<A-j>',      '<Esc><cmd>move .+1<cr>==gi',                                    desc = 'Move Line Down',       mode = 'i' },
    { '<A-k>',      '<Esc><cmd>move .-2<cr>==gi',                                    desc = 'Move Line Up',         mode = 'i' },
    { '<A-j>',      ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv",           desc = 'Move Text Down',       mode = 'x' },
    { '<A-k>',      ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv",     desc = 'Move Text Up',         mode = 'x' },
    { '<leader>r',  '<cmd>restart<cr>',                                              desc = 'Restart Neovim' },
    { '<leader>bd', '<cmd>bdelete<cr>',                                              desc = 'Delete Buffer' },
    { '<leader>bD', function() require('hhschen.utils').del_hid_buf() end,           desc = 'Delete Hidden Buffers' },
})

Config.later(function()
    map({
        { '<C-p>',      '<cmd>Pick files<cr>',                                       desc = 'Pick: Files' },
        { '<leader>fb', '<cmd>Pick buffers<cr>',                                     desc = 'Pick: Buffers' },
        { '<leader>fd', '<cmd>Pick diagnostic scope="current"<cr>',                  desc = 'Pick: Diagnostics (current)' },
        { '<leader>fD', '<cmd>Pick diagnostic scope="all"<cr>',                      desc = 'Pick: Diagnostics (workspace)' },
        { '<leader>fw', '<cmd>Pick grep pattern="<cword>"<cr>',                      desc = 'Pick: Grep (cword)' },
        { '<leader>f.', '<cmd>Pick resume<cr>',                                      desc = 'Pick: Resume' },
        { '<leader>f/', '<cmd>Pick grep_live<cr>',                                   desc = 'Pick: Grep (live)' },
        { '<leader>gc', '<cmd>Pick git_commits<cr>',                                 desc = 'Git: Commit' },
        { '<leader>gd', '<cmd>Pick git_hunks<cr>',                                   desc = 'Git: Diff (Hunks)' },
        { '<leader>gf', '<cmd>Pick git_files<cr>',                                   desc = 'Git: Files' },
        { 'gO',         '<cmd>Pick lsp scope="document_symbol"<cr>',                 desc = 'LSP: Document Symbols' },
        { 'gd',         '<cmd>Pick lsp scope="definition"<cr>',                      desc = 'LSP: Goto Definition' },
        { 'grd',        '<cmd>Pick lsp scope="declaration"<cr>',                     desc = 'LSP: Goto Declaration' },
        { 'gri',        '<cmd>Pick lsp scope="implementation"<cr>',                  desc = 'LSP: Goto Implementation' },
        { 'grr',        '<cmd>Pick lsp scope="references"<cr>',                      desc = 'LSP: References' },
        { 'grt',        '<cmd>Pick lsp scope="type_definition"<cr>',                 desc = 'LSP: Goto Type Definition' },
        { 'grw',        '<cmd>Pick lsp scope="workspace_symbol"<cr>',                desc = 'LSP: Workspace Symbols' },
        { '<leader>e',  '<cmd>lua MiniFiles.open()<cr>',                             desc = 'File Explorer' },
        { '<leader>-',  '<cmd>lua MiniFiles.open(vim.api.nvim_buf_get_name(0))<cr>', desc = 'File Explorer (current)' },
    })
end)
