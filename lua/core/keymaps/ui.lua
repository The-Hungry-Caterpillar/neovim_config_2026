local n = require("core.keymaps.helpers").n
n("<leader>u", "<Nop>", "UI")

vim.api.nvim_create_user_command("ToggleBackground", function()
  vim.o.background = vim.o.background == "dark" and "light" or "dark"
end, {})

local map = vim.keymap.set

-- UI toggles
map("n", "<leader>ul", function()
  vim.wo.cursorline = not vim.wo.cursorline
end, { desc = "Toggle cursorline" })

n("<leader>un", function()
  local enabled = not vim.wo.number

  vim.wo.number = enabled
  vim.wo.relativenumber = enabled

  vim.notify(
    "Line numbers: " .. (enabled and "ON" or "OFF"),
    vim.log.levels.INFO,
    { title = "UI" }
  )
end, "Toggle line numbers")

-- Toggle minimap
n("<leader>um", function()
  MiniMap.toggle()
end, "Toggle minimap")

map("n", "<leader>us", function()
  vim.wo.spell = not vim.wo.spell
end, { desc = "Toggle spell checking" })

map("n", "<leader>ub", function()
  vim.o.background = vim.o.background == "dark" and "light" or "dark"
end, { desc = "Toggle background" })

map("n", "<leader>ud", function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "Toggle diagnostics" })

n("<leader>uc", function()
  MiniExtra.pickers.colorschemes()
end, "Choose colorscheme")

n("<leader>uz", "<cmd>ZenMode<CR>", "Toggle Zen mode")


-- Toggle LSP semantic highlighting
-- Disable semantic highlighting by default
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    vim.lsp.semantic_tokens.enable(false, { bufnr = args.buf })
  end,
})
n("<leader>uh", function()
  local semantic = vim.lsp.semantic_tokens
  local enabled = not semantic.is_enabled({ bufnr = 0 })

  semantic.enable(enabled, { bufnr = 0 })

  vim.notify(
    "Semantic highlighting: " .. (enabled and "ON" or "OFF"),
    vim.log.levels.INFO,
    { title = "UI" }
  )
end, "Toggle semantic highlighting")

vim.api.nvim_create_autocmd("FileType", {
  pattern = "aerial",
  callback = function()
    local win = vim.api.nvim_get_current_win()
    vim.wo[win].cursorline = true
    vim.wo[win].winhighlight = "CursorLine:Visual"
  end,
})
