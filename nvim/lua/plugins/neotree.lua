-- ~/.config/nvim/lua/plugins/neotree.lua
return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    source_selector = {
      winbar = false,
      statusline = false,
    },
    window = {
      width = 40,
      mappings = {
        ["e"] = function(state)
          local win = state.winid
          local current_width = vim.api.nvim_win_get_width(win)
          local normal = 50
          local expanded = 90
          if current_width >= expanded then
            vim.api.nvim_win_set_width(win, normal)
          else
            vim.api.nvim_win_set_width(win, expanded)
          end
        end,
      },
    },
    git_status = {
      window = {
        mappings = {
          ["<space>gc"] = "git_commit",
          ["gc"] = "git_commit",
        },
      },
    },
  },
}
