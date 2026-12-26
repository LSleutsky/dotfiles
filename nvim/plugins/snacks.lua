return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        files = {
          hidden = true,
          ignored = true,
          exclude = {
            ".git",
            "node_modules",
            "dist",
            "build",
            ".next",
            ".cache",
            ".venv",
            "target",
            "package-lock.json",
            "pnpm-lock.yaml",
            "yarn.lock",
            "bun.lock",
            "bun.lockb",
            "Cargo.lock",
            "uv.lock",
          },
        },
      },
    },
  },
}
