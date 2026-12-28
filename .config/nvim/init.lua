do
  vim.loader.enable()
  vim.o.exrc = true
end

vim.pack.add({ "https://github.com/nvim-mini/mini.nvim" }) -- bootstrap mini.nvim


---@class Config
_G.Config = {}

local misc = require('mini.misc')
local gr = vim.api.nvim_create_augroup('user_config', {})
local startup = vim.fn.argc(-1) > 0 and 'now' or 'later'

Config.now = function(f) misc.safely('now', f) end
Config.later = function(f) misc.safely('later', f) end
Config.now_if_args = function (f) misc.safely(startup, f) end
Config.on_event = function(ev, f) misc.safely('event:' .. ev, f) end
Config.on_filetype = function(ft, f) misc.safely('filetype:' .. ft, f) end

---@param event string|string[]
---@param pattern string|string[]|nil
---@param callback function
---@param desc string
---@param opts? vim.api.keyset.create_autocmd Extra options, e.g. { once = true }
---@return integer id for nvim_del_autocmd()
Config.new_autocmd = function(event, pattern, callback, desc, opts)
  opts = vim.tbl_extend('force', { group = gr, pattern = pattern, callback = callback, desc = desc }, opts or {})
  return vim.api.nvim_create_autocmd(event, opts)
end

---@param plugin_name string
---@param kinds string|string[]|nil 'install' | 'update' | 'delete'; nil = any
---@param callback fun(data: table)
---@param desc string
---@return integer id for nvim_del_autocmd()
Config.on_packchanged = function(plugin_name, kinds, callback, desc)
  if type(kinds) == 'string' then kinds = { kinds } end
  local f = function(ev)
    local data = ev.data
    if data.spec.name ~= plugin_name then return end
    if kinds and not vim.tbl_contains(kinds, data.kind) then return end
    if not data.active and data.kind ~= 'delete' then vim.cmd.packadd(plugin_name) end
    callback(data)
  end
  return Config.new_autocmd('PackChanged', nil, f, desc)
end
