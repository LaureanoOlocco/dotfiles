return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  opts = function()
    local mercury = {
      base = "#171721",
      surface = "#232334",
      surface2 = "#2D2D42",
      text = "#DDDDE5",
      muted = "#9D9DA8",
      primary = "#8DA4F5",
      success = "#77C599",
      warning = "#FC9B6F",
      error = "#FC92B4",
      info = "#77BECF",
    }

    local mercury_theme = {
      normal = {
        a = { fg = mercury.base, bg = mercury.primary, gui = "bold" },
        b = { fg = mercury.text, bg = mercury.surface2 },
        c = { fg = mercury.text, bg = mercury.surface },
      },
      insert = {
        a = { fg = mercury.base, bg = mercury.success, gui = "bold" },
        b = { fg = mercury.text, bg = mercury.surface2 },
        c = { fg = mercury.text, bg = mercury.surface },
      },
      visual = {
        a = { fg = mercury.base, bg = mercury.warning, gui = "bold" },
        b = { fg = mercury.text, bg = mercury.surface2 },
        c = { fg = mercury.text, bg = mercury.surface },
      },
      replace = {
        a = { fg = mercury.base, bg = mercury.error, gui = "bold" },
        b = { fg = mercury.text, bg = mercury.surface2 },
        c = { fg = mercury.text, bg = mercury.surface },
      },
      command = {
        a = { fg = mercury.base, bg = mercury.info, gui = "bold" },
        b = { fg = mercury.text, bg = mercury.surface2 },
        c = { fg = mercury.text, bg = mercury.surface },
      },
      inactive = {
        a = { fg = mercury.muted, bg = mercury.surface, gui = "bold" },
        b = { fg = mercury.muted, bg = mercury.surface },
        c = { fg = mercury.muted, bg = mercury.surface },
      },
    }

    local function lsp_clients()
      local clients = vim.lsp.get_clients({ bufnr = 0 })
      if #clients == 0 then return "" end

      local names = {}
      for _, client in ipairs(clients) do
        if client.name ~= "null-ls" then table.insert(names, client.name) end
      end
      if #names == 0 then return "" end

      return "  " .. table.concat(names, ",")
    end

    return {
      options = {
        theme = mercury_theme,
        section_separators = { left = "", right = "" },
        component_separators = "",
        globalstatus = true,
        disabled_filetypes = {
          statusline = { "dashboard", "alpha", "snacks_dashboard" },
        },
      },
      sections = {
        lualine_a = {
          { "mode", separator = { left = "" }, right_padding = 1 },
        },
        lualine_b = {
          { "branch", icon = "" },
          {
            "diff",
            symbols = {
              added = " ",
              modified = " ",
              removed = " ",
            },
          },
        },
        lualine_c = {
          {
            "filename",
            path = 1,
            symbols = {
              modified = " ●",
              readonly = " 󰌾",
              unnamed = "[No Name]",
            },
          },
        },
        lualine_x = {
          {
            "diagnostics",
            sources = { "nvim_lsp" },
            symbols = {
              error = " ",
              warn = " ",
              info = " ",
              hint = "󰌵 ",
            },
          },
          { lsp_clients, color = { gui = "italic" } },
          { "filetype", icon_only = false },
        },
        lualine_y = {
          { "progress" },
        },
        lualine_z = {
          { "location", separator = { right = "" }, left_padding = 1 },
        },
      },
      inactive_sections = {
        lualine_a = {
          { "filename", path = 1, separator = { left = "", right = "" } },
        },
        lualine_b = {},
        lualine_c = {},
        lualine_x = {},
        lualine_y = {},
        lualine_z = {},
      },
    }
  end,
}
