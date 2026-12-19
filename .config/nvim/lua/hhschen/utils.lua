---@class hhschen.utils
local M = {}
local api = vim.api

--- Delete all listed buffers that are not shown in any window
function M.del_hid_buf()
    local visible = {}
    for _, win in ipairs(api.nvim_list_wins()) do
        visible[api.nvim_win_get_buf(win)] = true
    end

    local deleted, skipped = 0, 0
    for _, buf in ipairs(api.nvim_list_bufs()) do
        if vim.bo[buf].buflisted and not visible[buf] then
            if vim.bo[buf].modified then
                skipped = skipped + 1
            elseif pcall(api.nvim_buf_delete, buf, {}) then
                deleted = deleted + 1
            end
        end
    end

    local msg = ("Deleted %d hidden buffer%s"):format(deleted, deleted == 1 and "" or "s")
    if skipped > 0 then
        msg = msg .. (" (%d skipped, unsaved changes)"):format(skipped)
    end
    vim.notify(msg)
end


local state = vim.fn.stdpath('state') --[[@as string]]
local data_dirs = {
    cache = vim.fn.stdpath('cache') --[[@as string]], -- vim.loader byte-code cache, ...
    shada = vim.fs.joinpath(state, 'shada'),          -- command/search history, marks, registers
    undo = vim.fs.joinpath(state, 'undo'),            -- persistent undo history
}
M.data_names = { 'cache', 'shada', 'undo' }           -- also the default order

--- Delete Nvim's cache, ShaDa and undo files (after confirming)
---@param names? string[] any of 'cache', 'shada', 'undo'
function M.clear_data(names)
    names = (names and #names > 0) and names or M.data_names
    for _, name in ipairs(names) do
        if not data_dirs[name] then
            return vim.notify(('Unknown: %s (options: %s)'):format(name, table.concat(M.data_names, ', ')),
                vim.log.levels.ERROR)
        end
    end

    local list = vim.tbl_map(function(n) return '  ' .. vim.fn.fnamemodify(data_dirs[n], ':~') end, names)
    local msg = 'Delete these directories?\n' .. table.concat(list, '\n')
    if vim.fn.confirm(msg, '&Yes\n&No', 2) ~= 1 then return end

    for _, name in ipairs(names) do
        vim.fs.rm(data_dirs[name], { recursive = true, force = true })
    end
    if vim.tbl_contains(names, 'shada') then vim.o.shadafile = 'NONE' end
    vim.notify('Cleared ' .. table.concat(names, ', ') .. '. Restart Nvim.')
end

return M
