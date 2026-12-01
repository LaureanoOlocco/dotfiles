return {
  "AstroNvim/astroui",
  opts = function(_, opts)
    vim.api.nvim_create_autocmd("ColorScheme", {
      callback = function()
        local normal = vim.api.nvim_get_hl(0, { name = "Normal" })
        local comment = vim.api.nvim_get_hl(0, { name = "Comment" })
        local fg = normal.fg
        local fg_muted = comment.fg or normal.fg
        local bg = "NONE"
        vim.api.nvim_set_hl(0, "WinBar", { bg = bg, bold = true })
        vim.api.nvim_set_hl(0, "WinBarNC", { bg = bg })
        for _, group in ipairs(vim.fn.getcompletion("Aerial*", "highlight")) do
          local hl = vim.api.nvim_get_hl(0, { name = group })
          hl.bg = vim.api.nvim_get_hl(0, { name = "WinBar" }).bg
          vim.api.nvim_set_hl(0, group, hl)
        end
        -- Neo-tree source selector
        vim.api.nvim_set_hl(0, "NeoTreeTabActive", { fg = fg, bg = bg, bold = true })
        vim.api.nvim_set_hl(0, "NeoTreeTabInactive", { fg = fg_muted, bg = bg })
        vim.api.nvim_set_hl(0, "NeoTreeTabSeparatorActive", { fg = fg_muted, bg = bg })
        vim.api.nvim_set_hl(0, "NeoTreeTabSeparatorInactive", { fg = fg_muted, bg = bg })
        vim.api.nvim_set_hl(0, "NeoTreeSourceSelectorTabActive", { fg = fg, bg = bg, bold = true })
        vim.api.nvim_set_hl(0, "NeoTreeSourceSelectorTabInactive", { fg = fg_muted, bg = bg })
        vim.api.nvim_set_hl(0, "NeoTreeSourceSelectorTabSeparatorActive", { fg = fg_muted, bg = bg })
        vim.api.nvim_set_hl(0, "NeoTreeSourceSelectorTabSeparatorInactive", { fg = fg_muted, bg = bg })
      end,
    })
    return opts
  end,
}
