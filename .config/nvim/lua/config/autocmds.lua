--Auto cd command
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    local path = vim.fn.argv(0)
    if type(path) == "string" and vim.fn.isdirectory(path) == 1 then
      vim.cmd.cd(path)
    end
  end,
})
