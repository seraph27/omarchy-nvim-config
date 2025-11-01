-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.have_nerd_font = true
vim.opt.fileformats = { "unix", "dos", "mac" }
vim.opt.relativenumber = false

-- Tab settings for competitive programming
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Wildmenu
vim.opt.wildmenu = true
vim.opt.wildmode = { "longest:full", "full" }

-- Disable list chars (dashes showing spaces)
vim.opt.list = false

-- Scroll offset
vim.opt.scrolloff = 10

-- Clipboard
vim.schedule(function()
  vim.opt.clipboard = "unnamedplus"
end)

-- Diagnostic configuration
vim.diagnostic.config({
  virtual_text = { prefix = "●", spacing = 2 },
  signs = true,
  underline = true,
  update_in_insert = false,
})

-- Disable autoformatting globally
vim.g.autoformat = false
