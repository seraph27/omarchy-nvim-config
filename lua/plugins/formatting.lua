-- Disable auto-formatting for competitive programming
return {
  {
    "stevearc/conform.nvim",
    opts = {
      -- Disable formatters for competitive programming languages
      formatters_by_ft = {
        cpp = {},
        python = {},
        py = {},
      },
      -- Disable format on save
      format_on_save = false,
    },
  },
  -- Disable LSP formatting for competitive programming
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      -- Disable formatting capability for clangd and pyright
      if not opts.servers then
        opts.servers = {}
      end
      
      -- Disable formatting for C++
      if opts.servers.clangd then
        opts.servers.clangd.on_attach = function(client, bufnr)
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
        end
      end
      
      -- Disable formatting for Python
      if opts.servers.pyright then
        opts.servers.pyright.on_attach = function(client, bufnr)
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
        end
      end
      
      return opts
    end,
  },
}

