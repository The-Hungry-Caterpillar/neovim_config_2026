local M = {}
local function set(mode, lhs, rhs, desc, opts)
  opts = opts or {}
  opts.desc = desc
  if opts.silent == nil then opts.silent = true end
  vim.keymap.set(mode, lhs, rhs, opts)
end
function M.n(lhs, rhs, desc, opts) set("n", lhs, rhs, desc, opts) end
function M.i(lhs, rhs, desc, opts) set("i", lhs, rhs, desc, opts) end
function M.v(lhs, rhs, desc, opts) set("v", lhs, rhs, desc, opts) end
function M.t(lhs, rhs, desc, opts) set("t", lhs, rhs, desc, opts) end
return M
