local function copy_location()
  local first, last = vim.fn.line("v"), vim.fn.line(".")
  if first > last then
    first, last = last, first
  end

  local location = vim.fn.expand("%:.") .. ":" .. first
  if first ~= last then
    location = location .. "-" .. last
  end

  vim.fn.setreg("+", location)
  vim.notify("Copied " .. location)
end

return {
  "folke/snacks.nvim",
  keys = {
    { "<leader>fy", copy_location, mode = { "n", "x" }, desc = "Copy Path and Line" },
  },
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
