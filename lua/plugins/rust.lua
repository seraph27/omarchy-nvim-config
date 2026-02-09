-- Rust support for Neovim
return {
  -- rust.vim for syntax highlighting and basic Rust support
  {
    "rust-lang/rust.vim",
    ft = "rust",
    init = function()
      -- Don't auto-format on save (we handle this manually)
      vim.g.rustfmt_autosave = 0
    end,
  },
}
