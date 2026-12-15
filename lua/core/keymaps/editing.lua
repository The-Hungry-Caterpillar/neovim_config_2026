local m = require("core.keymaps.helpers")
-- Use display lines when wrapping, but respect counts in normal mode.
m.n("j", function() return vim.v.count == 0 and "gj" or "j" end,
  "Down (display line when wrapped)", { expr = true })
m.n("k", function() return vim.v.count == 0 and "gk" or "k" end,
  "Up (display line when wrapped)", { expr = true })
m.v("j", "gj", "Down display line")
m.v("k", "gk", "Up display line")
m.v("J", ":m '>+1<CR>gv=gv", "Move selection down")
m.v("K", ":m '<-2<CR>gv=gv", "Move selection up")
m.n("<C-d>", "<C-d>zz", "Half-page down (center)")
m.n("<C-u>", "<C-u>zz", "Half-page up (center)")
m.n("N", "Nzt", "Previous search match")
m.n("n", "nzt", "Next search match")
m.n("K", "gqq", "Wrap line")
m.i("<C-l>", function()
  local col, width = vim.fn.col("."), 80
  if col < width then
    vim.api.nvim_put({ string.rep("-", width - col + 1) }, "c", true, true)
  end
end, "Insert divider to 80 columns")
