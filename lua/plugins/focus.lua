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

        -- Get colors from the active colorscheme
        local bg = get_theme_bg()
        local fg = vim.api.nvim_get_hl(0, { name = "Comment" }).fg

        -- Create window-specific highlights
        local ns = vim.api.nvim_create_namespace("ZenBackground")

        -- Opaque background
        if bg then
          vim.api.nvim_set_hl(ns, "Normal", {
            bg = bg,
          })
          vim.api.nvim_set_hl(ns, "NormalFloat", {
            bg = bg,
          })
        end

        -- Border color from current colorscheme
        vim.api.nvim_set_hl(ns, "ZenBorder", {
          fg = fg,
          bg = bg,
        })

        -- Apply highlights to Zen window
        vim.api.nvim_win_set_hl_ns(win, ns)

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
