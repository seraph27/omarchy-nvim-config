-- Custom snippets for competitive programming
return {
  {
    "L3MON4D3/LuaSnip",
    dependencies = {
      "rafamadriz/friendly-snippets",
    },
    config = function()
      local luasnip = require("luasnip")

      -- Load custom competitive programming snippets
      require("luasnip.loaders.from_vscode").lazy_load({
        paths = {
          vim.fn.expand("~") .. "/Documents/competitve-programming/lib/snippets",
        },
      })

      -- LuaSnip configuration
      luasnip.config.set_config({
        history = true,
        updateevents = "TextChanged,TextChangedI",
      })

      -- Load friendly-snippets
      require("luasnip.loaders.from_vscode").lazy_load()
    end,
  },
}

