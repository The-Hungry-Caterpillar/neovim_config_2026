local n = require("core.keymaps.helpers").n
n("<leader>u", "<Nop>", "UI")
-- Plugin supplies :ThemeSwitch after VeryLazy.
vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = function()
    n("<leader>uc", "<cmd>ThemeSwitch<CR>", "Choose colorscheme")
  end,
})

vim.api.nvim_create_user_command("ToggleBackground", function()
  vim.o.background = vim.o.background == "dark" and "light" or "dark"
end, {})

local map = vim.keymap.set

-- UI toggles
map("n", "<leader>ul", function()
  vim.wo.cursorline = not vim.wo.cursorline
end, { desc = "Toggle cursorline" })

map("n", "<leader>us", function()
  vim.wo.spell = not vim.wo.spell
end, { desc = "Toggle spell checking" })

map("n", "<leader>ub", function()
  vim.o.background = vim.o.background == "dark" and "light" or "dark"
end, { desc = "Toggle background" })

map("n", "<leader>ud", function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "Toggle diagnostics" })
