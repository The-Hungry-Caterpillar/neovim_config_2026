local miniclue = require("mini.clue")
require("mini.clue").setup({
  triggers = {

    -- Leader
    { mode = "n", keys = "<Leader>" },
    { mode = "x", keys = "<Leader>" },

    -- Saving
    { mode = "n", keys = "w" },

    -- Built-in Neovim commands
    { mode = { "n", "x" }, keys = "g" },
    { mode = { "n", "x" }, keys = "z" },

    -- Navigation
    { mode = "n", keys = "[" },
    { mode = "n", keys = "]" },

    -- Window management
    { mode = "n", keys = "<C-w>" },

    -- Marks
    { mode = { "n", "x" }, keys = "'" },
    { mode = { "n", "x" }, keys = "`" },

    -- Registers
    { mode = { "n", "x" }, keys = '"' },
    { mode = { "i", "c" }, keys = "<C-r>" },

    -- Built-in completion
    { mode = "i", keys = "<C-x>" },

  },

  clues = {
    -- Show “real” keymaps with desc from config
    miniclue.gen_clues.builtin_completion(),
    miniclue.gen_clues.g(),
    miniclue.gen_clues.square_brackets(),
    miniclue.gen_clues.marks(),
    miniclue.gen_clues.registers(),
    miniclue.gen_clues.windows(),
    miniclue.gen_clues.z(),

    -- Extra labels for prefixes (nice UX)
    { mode = "n", keys = "<Leader>",  desc = "all"            },
    { mode = "n", keys = "<leader>b", desc = "Buffers"        },
    { mode = "n", keys = "<leader>c", desc = "Coding"         },
    { mode = "n", keys = "<leader>g", desc = "Git"            },
    { mode = "n", keys = "<leader>m", desc = "Mini"           },
    { mode = "n", keys = "<leader>q", desc = "Quit"           },
    { mode = "n", keys = "<leader>s", desc = "Split / window" },
    { mode = "n", keys = "<leader>u", desc = "UI"             },
    { mode = "n", keys = "<leader>x", desc = "Diagnostics"    },
    { mode = "n", keys = "<leader>w", desc = "Write / save"   },

  },

  window = {
    delay = 250,
    config = { width = "auto" },
  },
})


