-- This will run last in the setup process.
-- This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here

vim.opt.clipboard = "unnamedplus"
vim.opt.relativenumber = false

vim.filetype.add {
  extension = {
    -- Keep YAML highlighting, but use a distinct filetype so yamlls does not
    -- report YAML diagnostics or run yamllint on ytt template expressions.
    ytt = "yaml.ytt",
  },
}
vim.treesitter.language.register("yaml", "yaml.ytt")

vim.api.nvim_create_autocmd("BufEnter", {
  pattern = "*.ytt",
  callback = function(args)
    if vim.bo[args.buf].filetype ~= "yaml.ytt" then
      vim.bo[args.buf].filetype = "yaml.ytt"
      vim.diagnostic.reset(nil, args.buf)
    end
  end,
})

vim.keymap.set("n", "<Esc>", function()
  vim.cmd("nohlsearch")
  vim.cmd("Noice dismiss")
  vim.fn.setreg("/", "")
end, { desc = "Clear search completely" })

local function apply_transparency()
  local groups = {
    "Normal",
    "NormalNC",
    "NormalFloat",
    "FloatBorder",
    "SignColumn",
    "EndOfBuffer",
    "LineNr",
    "CursorLine",
    "CursorLineNr",
    "FoldColumn",
    "WinBar",
    "WinBarNC",
    "TabLineFill",
    "NeoTreeNormal",
    "NeoTreeNormalNC",
    "NeoTreeEndOfBuffer",
    "NeoTreeWinSeparator",
    "NeoTreeTabActive",
    "NeoTreeTabInactive",
    "NeoTreeTabSeparatorActive",
    "NeoTreeTabSeparatorInactive",
    "NeoTreeSourceSelectorTabActive",
    "NeoTreeSourceSelectorTabInactive",
    "NeoTreeSourceSelectorTabSeparatorActive",
    "NeoTreeSourceSelectorTabSeparatorInactive",
  }

  for _, group in ipairs(groups) do
    local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = group })
    if ok then
      hl.bg = nil
      vim.api.nvim_set_hl(0, group, hl)
    end
  end

  vim.api.nvim_set_hl(0, "SnacksDashboardHeader", { fg = "#8DA4F5", bg = "NONE", bold = true })
  vim.api.nvim_set_hl(0, "SnacksDashboardSpecial", { fg = "#8DA4F5", bg = "NONE" })
  vim.api.nvim_set_hl(0, "SnacksDashboardFooter", { fg = "#9D9DA8", bg = "NONE" })

  for _, group in ipairs({ "Comment", "Keyword", "Conditional", "Repeat", "Statement" }) do
    local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = group })
    if ok then
      hl.italic = true
      vim.api.nvim_set_hl(0, group, hl)
    end
  end
end

vim.api.nvim_create_autocmd({ "VimEnter", "ColorScheme" }, {
  callback = apply_transparency,
})

apply_transparency()
