local function hackerman_highlights()
  local theme = vim.trim(vim.fn.system({ "omarchy", "theme", "current" }))

  if theme:lower() == "hackerman" then
    vim.api.nvim_set_hl(0, "Visual", {
      bg = "#24553A",
      fg = "#E8FFF0",
    })
    -- The theme's red is a green, so deletions look like additions.
    vim.api.nvim_set_hl(0, "DiffDelete", { bg = "#4B1C24" })
  end
end

if vim.fn.executable("omarchy") == 1 then
  vim.api.nvim_create_autocmd("ColorScheme", {
    callback = hackerman_highlights,
  })

  hackerman_highlights()
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
    "css",
    "scss",
    "json",
    "jsonc",
  },
  callback = function(event)
    -- Without a Prettier or oxfmt config, the language server would format with its own style.
    vim.b[event.buf].autoformat = #require("conform").list_formatters(event.buf) > 0
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "python", "rust" },
  callback = function(event)
    vim.b[event.buf].autoformat = true
  end,
})
