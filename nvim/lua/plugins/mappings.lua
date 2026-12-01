return {
  "AstroNvim/astrocore",
  opts = {
    mappings = {
      n = {
        ["d"] = { '"_d', desc = "Delete without copying" },
        ["<Leader>d"] = { "d", desc = "Cut" },
        ["<M-e>"] = { "<Cmd>Neotree toggle<CR>", desc = "Toggle file tree" },
        ["<M-j>"] = { ":move .+1<CR>==", desc = "Move line down" },
        ["<M-k>"] = { ":move .-2<CR>==", desc = "Move line up" },
        ["<Tab>"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
        ["<S-Tab>"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },
        ["<Leader>gc"] = false,
      },
      i = {
        ["<C-s>"] = { "<Cmd>silent! update!<CR>", desc = "Force write" },
      },
      x = {
        ["d"] = { '"_d', desc = "Delete without copying" },
        ["<Leader>d"] = { "d", desc = "Cut" },
      },
    },
  },
}
