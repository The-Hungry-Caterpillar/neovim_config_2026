local n = require("core.keymaps.helpers").n
n("<C-h>", "<cmd>TmuxNavigateLeft<CR>", "Tmux: focus left")
n("<C-j>", "<cmd>TmuxNavigateDown<CR>", "Tmux: focus down")
n("<C-k>", "<cmd>TmuxNavigateUp<CR>", "Tmux: focus up")
n("<C-l>", "<cmd>TmuxNavigateRight<CR>", "Tmux: focus right")
n("<C-\\>", "<cmd>TmuxNavigatePrevious<CR>", "Tmux: previous pane")
