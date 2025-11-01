-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Competitive programming template auto-insertion
vim.api.nvim_create_augroup("cp-templates", { clear = true })

vim.api.nvim_create_autocmd("BufNewFile", {
  group = "cp-templates",
  pattern = "*/projecteuler/*.py",
  command = "0r ~/Documents/competitve-programming/templates/py_template.py",
})

vim.api.nvim_create_autocmd("BufNewFile", {
  group = "cp-templates",
  pattern = "*/codeforces/*.cpp",
  command = "0r ~/Documents/competitve-programming/templates/codeforces.cpp",
})

vim.api.nvim_create_autocmd("BufNewFile", {
  group = "cp-templates",
  pattern = "*/cses/*.cpp",
  command = "0r ~/Documents/competitve-programming/templates/mintemplate.cpp",
})

vim.api.nvim_create_autocmd("BufNewFile", {
  group = "cp-templates",
  pattern = "*/atcoder/*.cpp",
  command = "0r ~/Documents/competitve-programming/templates/atcoder.cpp",
})

vim.api.nvim_create_autocmd("BufNewFile", {
  group = "cp-templates",
  pattern = "*/zj/*.cpp",
  command = "0r ~/Documents/competitve-programming/templates/mintemplate.cpp",
})

vim.api.nvim_create_autocmd("BufNewFile", {
  group = "cp-templates",
  pattern = "*/qoj/*.cpp",
  command = "0r ~/Documents/competitve-programming/templates/mintemplate.cpp",
})

vim.api.nvim_create_autocmd("BufNewFile", {
  group = "cp-templates",
  pattern = "*/usaco/*.cpp",
  command = "0r ~/Documents/competitve-programming/templates/codeforces.cpp",
})

-- Auto-close empty buffers after CompetiTest receives problems
vim.api.nvim_create_autocmd("User", {
  pattern = "CompetiTestReceive",
  callback = function()
    -- Close any empty unnamed buffers
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_valid(buf) and vim.api.nvim_buf_get_name(buf) == "" then
        local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
        if #lines == 1 and lines[1] == "" then
          vim.api.nvim_buf_delete(buf, { force = true })
        end
      end
    end
  end,
})
