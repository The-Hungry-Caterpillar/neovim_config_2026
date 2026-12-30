-------------------------------------------------------------------------------
-- Focus / Zen Mode
-------------------------------------------------------------------------------

-- Blend foreground and background colors for paragraph dimming
local function blend(fg, bg, alpha)
  local function channel(color, shift)
    return math.floor(color / (2 ^ shift)) % 256
  end

  local result = 0

  for _, shift in ipairs({ 16, 8, 0 }) do
    local f = channel(fg, shift)
    local b = channel(bg, shift)

    result = result
      + math.floor(f * alpha + b * (1 - alpha)) * (2 ^ shift)
  end

  return string.format("#%06x", result)
end

-- Match focus colors to the active colorscheme
local function update_focus_colors()
  local normal = vim.api.nvim_get_hl(0, { name = "Normal" })
  local comment = vim.api.nvim_get_hl(0, { name = "Comment" })

  local bg = normal.bg
  local fg = normal.fg

  -- Border matches current colorscheme
  vim.api.nvim_set_hl(0, "ZenBorder", {
    fg = comment.fg or fg or "NONE",
    bg = bg or "NONE",
  })

  -- Dim surrounding paragraphs
  if fg and bg then
    vim.g.limelight_conceal_guifg = blend(fg, bg, 0.25)
  end
end

local diagnostics_were_enabled

-------------------------------------------------------------------------------
-- Plugins
-------------------------------------------------------------------------------

return {
  {
    "folke/zen-mode.nvim",
    cmd = "ZenMode",

    dependencies = {
      "junegunn/limelight.vim",
    },

    opts = {
      border = "rounded",

      window = {
        width = function()
          return math.min(90, math.floor(vim.o.columns * 0.80))
        end,

        height = 0.85,
        backdrop = 0.60,

        options = {
          number = false,
          relativenumber = false,
          cursorline = false,
          signcolumn = "no",
          foldcolumn = "0",
          statuscolumn = "",
        },
      },

      plugins = {
        twilight = { enabled = false },
        gitsigns = { enabled = true },
      },

      -- Enter Zen Mode
      on_open = function()
        -- Match active colorscheme
        update_focus_colors()

        -- Hide diagnostics
        diagnostics_were_enabled = vim.diagnostic.is_enabled()
        vim.diagnostic.enable(false)

        -- Enable paragraph dimming
        vim.cmd("Limelight")
      end,

      -- Exit Zen Mode
      on_close = function()
        -- Disable paragraph dimming
        vim.cmd("Limelight!")

        -- Restore diagnostics
        if diagnostics_were_enabled ~= nil then
          vim.diagnostic.enable(diagnostics_were_enabled)
          diagnostics_were_enabled = nil
        end
      end,
    },
  },

  {
    "junegunn/limelight.vim",
    cmd = "Limelight",

    init = function()
      vim.g.limelight_paragraph_span = 0
      vim.g.limelight_default_coefficient = 0.7
      vim.g.limelight_priority = -1
      vim.g.limelight_conceal_ctermfg = 240
    end,
  },
}
