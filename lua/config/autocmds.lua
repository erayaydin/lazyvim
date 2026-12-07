-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Temporary and secret files (pass, sops, mail drafts): no undo, swap or shada on disk
-- Patterns without "/" match the file name only
local private = { "/dev/shm/*", "/tmp/*", "*[Ss]ecret*", "*/*[Ss]ecret*/*", "*/neomutt/tmp/*" }
if vim.env.TMPDIR then
  table.insert(private, vim.env.TMPDIR .. "/*")
end
vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
  group = vim.api.nvim_create_augroup("private_files", { clear = true }),
  pattern = private,
  callback = function()
    vim.opt_local.undofile = false
    vim.opt_local.swapfile = false
    vim.o.shada = ""
  end,
})
