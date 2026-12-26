return {
  "folke/snacks.nvim",
  opts = function(_, opts)
    for _, item in ipairs(opts.dashboard.preset.keys) do
      if item.key == "f" then
        item.action = function()
          Snacks.picker.files()
        end
      end
    end
  end,
}
