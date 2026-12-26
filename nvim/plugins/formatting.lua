return {
  "stevearc/conform.nvim",
  opts = {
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
