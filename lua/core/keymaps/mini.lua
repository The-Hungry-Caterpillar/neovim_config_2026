local n = require("core.keymaps.helpers").n
n("<leader>e", function()
  require("mini.files").open(vim.fn.getcwd(), false)
end, "Open MiniFiles at cwd")
n("<leader><space>", function()
  require("mini.pick").builtin.files()
end, "Fuzzy finder")
