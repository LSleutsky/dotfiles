local function selection_highlight()
  local theme = vim.trim(vim.fn.system({ "omarchy", "theme", "current" }))

  if theme:lower() == "hackerman" then
    vim.api.nvim_set_hl(0, "Visual", {
      bg = "#24553A",
      fg = "#E8FFF0",
    })
  end
end

if vim.fn.executable("omarchy") == 1 then
  vim.api.nvim_create_autocmd("ColorScheme", {
    callback = selection_highlight,
  })

  selection_highlight()
end
