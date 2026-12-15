local n = require("core.keymaps.helpers").n
n("<leader>xj", vim.diagnostic.goto_next, "Next diagnostic")
n("<leader>xk", vim.diagnostic.goto_prev, "Previous diagnostic")
n("<leader>xd", vim.diagnostic.setloclist, "Diagnostics list")
n("<leader>xl", function()
  vim.diagnostic.open_float({ border = "rounded", source = "if_many" })
end, "Line diagnostics")

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    if vim.bo[args.buf].filetype ~= "r" then return end
    vim.bo[args.buf].textwidth = 80
    vim.bo[args.buf].formatexpr = ""
    vim.keymap.set("n", "K", function()
      if not vim.api.nvim_get_current_line():match("^%s*#") then return end
      vim.cmd("normal! gqq")
    end, { buffer = args.buf, desc = "Wrap R comment to 80 columns" })
  end,
})
