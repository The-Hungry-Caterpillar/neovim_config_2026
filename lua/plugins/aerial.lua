return {
  "stevearc/aerial.nvim",
  cmd = {
    "AerialToggle",
    "AerialOpen",
    "AerialClose",
  },

  opts = {
    -- Prefer Treesitter, fall back to LSP
    backends = { "treesitter", "lsp" },

    -- Show all symbols
    filter_kind = false,

    -- Sidebar appearance
    layout = {
      default_direction = "right",
      min_width = 25,
      max_width = 40,
    },

    -- Keep the outline synchronized with cursor movement
    highlight_on_hover = true,

    autojump = true,

    -- Show symbols belonging to current file
    attach_mode = "window",

    -- Close when switching buffer
    close_automatic_events = { "switch_buffer" },

    -- Highlight jump for this milliseconds
    highlight_on_jump = 500,

    resize_to_content = true,

    close_on_select = true,

  },
}
