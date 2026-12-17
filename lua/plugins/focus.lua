local function get_theme_bg()
  for _, group in ipairs({
    "NormalFloat",
    "Pmenu",
    "Normal",
  }) do
    local hl = vim.api.nvim_get_hl(0, {
      name = group,
      link = false,
    })
    if hl.bg then
      return hl.bg
    end
  end
  return nil
end

local diagnostics_were_enabled

return {
  {

    "folke/zen-mode.nvim",
    cmd = "ZenMode",
    dependencies = {
      "junegunn/limelight.vim",
    },

    opts = {

      border = "double",

      window = {

        width = function()
          return math.min(90, math.floor(vim.o.columns * 0.80))
        end,
        height = 0.85,
        backdrop = 0.60,

        options = {
          number = false,
          relativenumber = false,
          signcolumn = "no",
          foldcolumn = "0",
          statuscolumn = "",
        },

      },

      plugins = {
        twilight = { enabled = false },
        gitsigns = { enabled = true  },
      },

      on_open = function(win)
        -- Get current colorscheme colors
        local bg = get_theme_bg()
        local fg = vim.api.nvim_get_hl(0, { name = "Comment" }).fg

        if bg then
          -- Opaque window background
          vim.api.nvim_set_hl(0, "ZenNormal", {
            bg = bg,
          })

          -- Border with matching background
          vim.api.nvim_set_hl(0, "ZenBorder", {
            fg = fg or bg,
            bg = bg,
          })

          -- Apply highlights to Zen window
          vim.wo[win].winhighlight =
          "NormalFloat:ZenNormal,FloatBorder:ZenBorder,EndOfBuffer:ZenNormal"
        end

        -- Hide diagnostics
        diagnostics_were_enabled = vim.diagnostic.is_enabled()
        vim.diagnostic.enable(false)

        -- Enable paragraph dimming
        vim.cmd("Limelight")
      end,


      -- Restore normal highlighting
      on_close = function()
        vim.cmd("Limelight!")
        -- Restore diagnostics
        if diagnostics_were_enabled ~= nil then
          vim.diagnostic.enable(diagnostics_were_enabled)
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
      vim.g.limelight_conceal_guifg = "#586e75"
      vim.g.limelight_conceal_ctermfg = 240
    end,
  },

}
