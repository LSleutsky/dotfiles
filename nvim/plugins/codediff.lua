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
      { "<leader>gd", "<cmd>CodeDiff<cr>", desc = "Review Git Changes" },
      -- `origin/HEAD` is the remote's default branch, whatever it is named.
      { "<leader>gm", "<cmd>CodeDiff origin/HEAD...<cr>", desc = "Review Branch Changes" },
    },
    opts = {
      explorer = {
        initial_focus = "modified",
        focus_on_select = true,
        line_stats = { enabled = true },
      },
      diff = { compact = true, cycle_hunks_across_files = true },
      keymaps = {
        view = {
          next_file = "<Tab>",
          prev_file = "<S-Tab>",
          toggle_stage = "s",
          -- The default `<leader>b` swallows every `<leader>b*` buffer keymap.
          toggle_explorer = "<leader>E",
        },
      },
    },
    config = function(_, opts)
      local codediff = require("codediff")
      codediff.setup(opts)

      local function close_file()
        local session = codediff.get_session()
        if not session.modified.path and not session.original.path then
          return
        end

        -- Emptying the panes first stops the deleted buffer being replaced by an unrelated file.
        require("codediff.ui.refresh").select(session.tabpage, nil)
        Snacks.bufdelete(session.modified.bufnr)

        if session.explorer and vim.api.nvim_win_is_valid(session.explorer.winid) then
          vim.api.nvim_set_current_win(session.explorer.winid)
        end
      end

      local function close_and_open_lazygit()
        local git_root = codediff.get_session().git_root
        if require("codediff.ui.lifecycle").close() then
          Snacks.lazygit({ cwd = git_root })
        end
      end

      vim.api.nvim_create_autocmd("User", {
        pattern = "CodeDiffOpen",
        callback = function(event)
          if event.data.mode == "explorer" then
            codediff.set_keymap(event.data.tabpage, "n", "<leader>bd", close_file, { desc = "Close File" })
            codediff.set_keymap(event.data.tabpage, "n", "<leader>gg", close_and_open_lazygit, { desc = "Close Review and Open Lazygit" })
          end
        end,
      })

      -- Keep reviewed files out of the buffer tabs.
      vim.api.nvim_create_autocmd("BufAdd", {
        callback = function(event)
          if codediff.get_session() then
            vim.bo[event.buf].buflisted = false
          end
        end,
      })
    end,
  },
}
