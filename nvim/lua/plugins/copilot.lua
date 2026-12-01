local function copilot_node()
  local matches = vim.fn.glob(vim.fn.expand("~/.local/share/zed/node/*/bin/node"), false, true)
  if #matches > 0 then return matches[1] end
  return "node"
end

return {
  "AstroNvim/astrocommunity",
  { import = "astrocommunity.recipes.ai" },
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    build = ":Copilot auth",
    event = "BufReadPost",
    opts = {
      copilot_node_command = copilot_node(),
      panel = { enabled = false },
      suggestion = {
        auto_trigger = true,
        keymap = {
          accept = false,
        },
      },
    },
    specs = {
      {
        "AstroNvim/astrocore",
        opts = {
          options = {
            g = {
              ai_accept = function()
                if require("copilot.suggestion").is_visible() then
                  require("copilot.suggestion").accept()
                  return true
                end
              end,
            },
          },
        },
      },
    },
  },
  {
    "saghen/blink.cmp",
    optional = true,
    opts = function(_, opts)
      opts.keymap = opts.keymap or {}
      opts.keymap["<Tab>"] = { "snippet_forward", "fallback" }
      opts.keymap["<M-i>"] = {
        function()
          if vim.g.ai_accept then return vim.g.ai_accept() end
        end,
        "fallback",
      }
    end,
  },
}
