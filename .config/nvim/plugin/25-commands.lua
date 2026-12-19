local new_autocmd = Config.new_autocmd
local utils = require('hhschen.utils')

-- Autocommands
new_autocmd('TextYankPost', nil, function() vim.hl.hl_op() end, 'Highlight yanked text')

new_autocmd('VimResized', nil, function()
    local tab = vim.api.nvim_get_current_tabpage()
    vim.cmd('tabdo wincmd =')
    vim.api.nvim_set_current_tabpage(tab)
end, 'Equalize Splits On Resize')

-- :ClearData [cache|shada|undo ...]  (no argument = all)
vim.api.nvim_create_user_command('ClearData', function(o)
    utils.clear_data(o.fargs)
end, {
    nargs = '*',
    desc = 'Delete Nvim cache, ShaDa or undo files',
    complete = function(lead)
        return vim.tbl_filter(function(n) return vim.startswith(n, lead) end, utils.data_names)
    end,
})
