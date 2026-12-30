local function with_style(group, opts)
  local hl = vim.api.nvim_get_hl(0, {
    name = group,
    link = false,
  })

  return vim.tbl_extend("force", hl, opts)
end

local function apply()

  ---------------------------------------------------------------------------
  -- R syntax highlighting
  ---------------------------------------------------------------------------

  vim.api.nvim_set_hl(
    0,
    "@operator.r",
    with_style("Operator", { bold = true })
  )

  vim.api.nvim_set_hl(
    0,
    "@keyword.function.r",
    with_style("Keyword", { bold = true })
  )

  vim.api.nvim_set_hl(
    0,
    "@variable.parameter.r",
    with_style("Identifier", { italic = true })
  )

  vim.api.nvim_set_hl(
    0,
    "@comment.r",
    with_style("Comment", { italic = true })
  )

  ---------------------------------------------------------------------------
  -- UI highlighting
  ---------------------------------------------------------------------------

  -- Use the current theme's selection background
  local visual = vim.api.nvim_get_hl(0, {
    name = "Visual",
  })

  if visual.bg then

    -- File explorer selection
    vim.api.nvim_set_hl(
      0,
      "MiniFilesCursorLine",
      with_style("MiniFilesCursorLine", {
        bg = visual.bg,
        bold = true,
      })
    )

    -- Highlight the selected mini.pick item
    vim.api.nvim_set_hl(
      0,
      "MiniPickMatchCurrent",
      with_style("MiniPickMatchCurrent", {
        bg = visual.bg,
        bold = true,
      })
    )
  end

end

-- Initial startup
apply()

-- Reapply after changing colorschemes
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("CustomHighlights", {
    clear = true,
  }),
  callback = function()
    vim.schedule(apply)
  end,
})
