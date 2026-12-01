return {
  {
    "esmuellert/codediff.nvim",
    cmd = "CodeDiff",
    keys = {
      {
        "<Leader>gD",
        "<Cmd>CodeDiff main...HEAD<CR>",
        desc = "Compare current branch with main",
      },
      {
        "<Leader>gP",
        function() vim.cmd "CodeDiff @{upstream}" end,
        desc = "Compare working tree with upstream",
      },
    },
    opts = {
      explorer = {
        view_mode = "tree",
        flatten_dirs = false,
        width = 48,
      },
      keymaps = {
        view = {
          toggle_explorer = "<Leader>e",
          focus_explorer = "<Leader>gE",
        },
      },
    },
  },
}
