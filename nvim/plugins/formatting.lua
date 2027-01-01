-- `oxfmt` wins when a repo has both configs, since Prettier's is usually left over from a migration.
local web = { "oxfmt", "prettier", stop_after_first = true }

return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      javascript = web,
      javascriptreact = web,
      typescript = web,
      typescriptreact = web,
      vue = web,
      css = web,
      scss = web,
      json = web,
      jsonc = web,
      rust = { "rustfmt" },
    },
    formatters = {
      oxfmt = {
        require_cwd = true,
        cwd = function(_, ctx)
          return vim.fs.root(ctx.filename, {
            ".oxfmtrc.json",
            ".oxfmtrc.jsonc",
            "oxfmt.config.ts",
            "oxfmt.config.mts",
          })
        end,
      },
    },
  },
}
