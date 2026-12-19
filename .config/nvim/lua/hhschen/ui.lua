local M = {}

-- First char of mode() → { mini.statusline group suffix, fallback color source }
local modes = {
  n = { 'Normal', 'Directory' }, i = { 'Insert', 'Statement' }, v = { 'Visual', 'String' },
  R = { 'Replace', 'DiagnosticError' }, c = { 'Command', 'DiagnosticWarn' }, t = { 'Other', 'DiagnosticInfo' },
}

-- StlMode* links to MiniStatuslineMode* when defined, else a block colored from the fallback
local function set_hl()
  local get = function(name) return vim.api.nvim_get_hl(0, { name = name, link = false }) end
  local text = get('Normal').bg or 'Black'
  for _, mode in pairs(modes) do
    local mini = 'MiniStatuslineMode' .. mode[1]
    vim.api.nvim_set_hl(0, 'StlMode' .. mode[1], next(get(mini)) and { link = mini }
      or { fg = text, bg = get(mode[2]).fg, bold = true })
  end
end

set_hl()
Config.new_autocmd('ColorScheme', nil, set_hl, 'Update statusline mode colors')
Config.new_autocmd({ 'RecordingEnter', 'RecordingLeave' }, nil, function()
  vim.schedule(vim.cmd.redrawstatus) -- reg_recording() is still set during RecordingLeave
end, 'Redraw statusline on macro recording')

function M.mode()
  local m = vim.fn.mode():sub(1, 1)
  local mode = modes[m:find('[vVsS\22\19]') and 'v' or m] or modes.t
  return ('%%#StlMode%s# %s %%*'):format(mode[1], vim.fn.strtrans(m))
end

function M.macro()
  local reg = vim.fn.reg_recording()
  return reg == '' and '' or '%#DiagnosticError# @' .. reg .. ' %*'
end

local call = function(fn) return "%{%v:lua.require'hhschen.ui'." .. fn .. '()%} ' end

-- Default statusline with mode prepended, macro indicator after %=, path reduced to name
M.statusline = call('mode') .. vim.o.statusline
  :gsub('%%f', '%%t', 1)
  :gsub('%%=', function(s) return s .. call('macro') end, 1)

-- Right-aligned line numbers (default left-aligns the current line number)
M.statuscolumn = "%s%=%{v:virtnum ? '' : (&rnu && v:relnum ? v:relnum : (&nu ? v:lnum : ''))} "


return M
