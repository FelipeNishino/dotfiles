-- Jumps to html file for this typecript component
vim.keymap.set('n', '<Tab>', function()
  local target = vim.fn.expand('%:.:r'):gsub('%.spec$', '') .. '.html'
  if vim.fn.filereadable(target) == 1 then
    vim.cmd.edit(vim.fn.fnameescape(target))
  end
end, { buffer = true })
