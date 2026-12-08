local _M = {}

-- augroup helper
---@param name string the name of augroup
---@return integer augroup with prefix 'capru_'
function _M.augroup(name)
  return vim.api.nvim_create_augroup('capru_' .. name, { clear = true })
end

return _M
