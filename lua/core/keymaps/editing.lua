local m = require("core.keymaps.helpers")

-- Jump between paragraph beginnings
local function jump_paragraph(direction)
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  local current = vim.api.nvim_win_get_cursor(0)[1]

  local starts = {}

  for i, line in ipairs(lines) do
    if line:match("%S") and
       (i == 1 or not lines[i - 1]:match("%S")) then
      table.insert(starts, i)
    end
  end

  for _ = 1, vim.v.count1 do
    local target

    if direction == 1 then
      for _, line in ipairs(starts) do
        if line > current then
          target = line
          break
        end
      end
    else
      for i = #starts, 1, -1 do
        if starts[i] < current then
          target = starts[i]
          break
        end
      end
    end

    if not target then break end
    current = target
  end

  local col = lines[current]:find("%S")
  vim.api.nvim_win_set_cursor(0, { current, (col or 1) - 1 })
end

m.n("}", function()
  jump_paragraph(1)
end, "Next paragraph")

m.n("{", function()
  jump_paragraph(-1)
end, "Previous paragraph")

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
