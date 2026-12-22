local m = require("core.keymaps.helpers")
-- m.n("<leader>c", "<Nop>", "Coding")

-- Session-wide pipe preference; starts with magrittr.
local pipe = "%>%"
local function insert_pipe()
  -- Reinstall the mapping with a description matching the active pipe.
  m.i("jj", " " .. pipe, "Insert " .. pipe)
end

m.n("<leader>cj", function()
  pipe = pipe == "%>%" and "|>" or "%>%"
  insert_pipe()
  vim.notify("jj inserts " .. pipe, vim.log.levels.INFO, { title = "R pipe" })
end, "Toggle jj pipe")
insert_pipe()

local map = vim.keymap.set

-- Format
map("n", "<leader>cf", function()
  vim.lsp.buf.format({ async = true })
end, { desc = "Format buffer" })

-- Remap variables
m.n("<leader>cr", function()
  vim.lsp.buf.rename(nil, {
    name = "r_language_server",
  })
end, "Rename symbol")

-- Code actions
map("n", "<leader>ca", vim.lsp.buf.code_action,
  { desc = "Code actions" })

-- Documentation
map("n", "<leader>cd", function()
  vim.lsp.buf.hover({ border = "rounded" })
end, { desc = "Show documentation" })

-- Toggle comment
map("n", "<leader>cc", "gcc", {
  desc = "Toggle comment",
  remap = true,
})

-- Copy absolute file path
map("n", "<leader>cp", function()
  vim.fn.setreg("+", vim.fn.expand("%:p"))
  vim.notify("Copied absolute file path")
end, { desc = "Copy file path" })

-- Copy relative file path
map("n", "<leader>cy", function()
  vim.fn.setreg("+", vim.fn.expand("%"))
  vim.notify("Copied relative file path")
end, { desc = "Copy relative path" })
