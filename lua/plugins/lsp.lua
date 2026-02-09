-- LSP Configuration for competitive programming
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = false },
      servers = {
        -- C++ Language Server (clangd)
        clangd = {
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
            "--function-arg-placeholders=0",
            "--fallback-style=llvm",
          },
          init_options = {
            usePlaceholders = false,
            completeUnimported = true,
            clangdFileStatus = true,
          },
        },
        -- Python Language Server (pyright)
        pyright = {
          settings = {
            python = {
              analysis = {
                typeCheckingMode = "basic",
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
              },
            },
          },
        },
        -- Lua Language Server
        lua_ls = {
          settings = {
            Lua = {
              completion = {
                callSnippet = "Replace",
              },
              diagnostics = {
                globals = { "vim" },
              },
              workspace = {
                checkThirdParty = false,
              },
            },
          },
        },
        -- Rust Language Server (rust-analyzer)
        rust_analyzer = {
          cmd = { "/Users/seraph/.cargo/bin/rust-analyzer" },
          settings = {
            ["rust-analyzer"] = {
              checkOnSave = { command = "clippy" },
              cargo = {
                allFeatures = true,
                buildScripts = { enable = true },
                -- Use full path to cargo
                path = "/Users/seraph/.cargo/bin/cargo",
              },
              procMacro = { enable = true },
              inlayHints = { enable = false },
            },
          },
        },
      },
    },
  },
}

