-- Format JSON with jq (installed via Mason), without going through the LSP.
-- Shortcut: <Leader>lf (same key AstroNvim uses to format), but buffer-local.

vim.keymap.set("n", "<Leader>lf", function()
  local view = vim.fn.winsaveview()
  vim.cmd "silent keepjumps %!jq ."
  if vim.v.shell_error ~= 0 then
    vim.cmd "silent undo"
    vim.notify("jq: invalid JSON, could not format", vim.log.levels.ERROR, { title = "Format" })
  end
  vim.fn.winrestview(view)
end, { buffer = true, desc = "Format JSON with jq" })
