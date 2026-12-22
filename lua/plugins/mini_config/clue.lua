require("mini.clue").setup({
  triggers = {

    -- Leader
    { mode = "n", keys = "<Leader>" },
    { mode = "x", keys = "<Leader>" },

    -- Built-in “prefix” keys
    { mode = "n", keys = "w" },
    { mode = "n", keys = "g" },
    { mode = "n", keys = "[" },
    { mode = "n", keys = "]" },

    -- Optional: show after Ctrl-w (window commands)
    { mode = "n", keys = "<C-w>" },
  },

  clues = {
    -- Show “real” keymaps with desc from config
    require("mini.clue").gen_clues.builtin_completion(),
    require("mini.clue").gen_clues.g(),
    require("mini.clue").gen_clues.marks(),
    require("mini.clue").gen_clues.registers(),
    require("mini.clue").gen_clues.windows(),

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


