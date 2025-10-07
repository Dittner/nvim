return {
  -- LSP Configuration
  -- https://github.com/neovim/nvim-lspconfig
  "neovim/nvim-lspconfig",
  event = "VeryLazy",
  opts = {
    servers = {
      lua_ls = {
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            telemetry = { enable = false },
            diagnostics = {
              globals = { "vim", "require", "pcall", "pairs" },
            },
            workspace = {
              library = vim.api.nvim_get_runtime_file("~/.config/nvim/stylua.toml", true),
              checkThirdParty = false,
            },
            completion = {
              workspaceWord = true,
              callSnippet = "Replace",
            },
            hint = {
              enable = true,
            },
            format = {
              enable = false,
            },
          },
        },
      },
      clangd = {
        filetypes = { 'c', 'cpp' },
      },
      pyright = {
        settings = {
          pyright = {
            disableOrganizeImports = true,
          },
          python = {
            analysis = {
              diagnosticSeverityOverrides = {
                reportPrivateImportUsage = "none",
              },
              autoImportCompletion = true,
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "openFilesOnly",
              typeCheckingMode = "basic",
              -- stubPath = vim.fn.expand("~/.config/nvim/stubs"),
            },
          },
        },
      },
      ruff = {
        cmd = { "ruff", "server" },
      },
    },
  },
  dependencies = {
    { "hrsh7th/cmp-nvim-lsp", opts = {} },
    { "j-hui/fidget.nvim",    opts = {} },
  },
  config = function()
    vim.lsp.enable('lua_ls')
    vim.lsp.enable('ruff')
    vim.lsp.enable('pyright')
    vim.lsp.enable('clangd')

    vim.diagnostic.config({
      virtual_text = true, -- Enable virtual text for inline messages
      -- Other options can be configured here, such as:
      signs = true,
      -- float = true,
      -- underline = true,
    })

    -- Globally configure all LSP floating preview popups (like hover, signature help, etc)
    local open_floating_preview = vim.lsp.util.open_floating_preview
    function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
      opts = opts or {}
      opts.border = opts.border or "rounded" -- Set border to rounded
      return open_floating_preview(contents, syntax, opts, ...)
    end
  end,
}
