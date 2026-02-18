return { -- 1. Start of the plugin list
  { -- 2. Start of the SPECIFIC nvim-lspconfig plugin
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
    config = function()
      -- All your setup code goes here
      require("mason").setup()
      require("mason-lspconfig").setup({
        ensure_installed = { "gopls", "ts_ls", "lua_ls", "pyright", "bashls", "dockerls", "groovyls", "yamlls" },
      })
      
      vim.lsp.enable("gopls")
      vim.lsp.enable("ts_ls")
      vim.lsp.enable("lua_ls")
      vim.lsp.enable("pyright")
      vim.lsp.enable("bashls")
      vim.lsp.enable("dockerls")
      vim.lsp.enable("groovyls")
      vim.lsp.enable("yamlls")


      vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if client:supports_method('textDocument/completion') then
            vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
          end
          -- ... rest of your formatting code ...
        end,
      })
    end,
  }, -- end of nvim-lspconfig
} -- end of plugin list
