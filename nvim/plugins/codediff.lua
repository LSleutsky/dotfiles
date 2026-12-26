return {
  {
    "folke/snacks.nvim",
    keys = {
      { "<leader>gd", false },
    },
  },
  {
    "esmuellert/codediff.nvim",
    cmd = "CodeDiff",
    keys = {
      { "<leader>gd", "<cmd>CodeDiff HEAD<cr>", desc = "Review Git Changes" },
    },
    opts = {
      explorer = {
        initial_focus = "modified",
        focus_on_select = true,
      },
    },
  },
}
