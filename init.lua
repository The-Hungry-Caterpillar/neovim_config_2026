vim.g.mapleader = " "
vim.g.maplocalleader = ","
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("core.keymaps")
require("core.set")
require("core.lazy")
require("core.terminal")
require("core.highlights_minimal")

vim.cmd.colorscheme("solarized-osaka")
