-- Full-stack development configuration for Node.js (NestJS + Prisma + GraphQL) and React/Next.js
return {
  -- Import LazyVim extras for your tech stack (core extras moved to lazy.lua)
  { import = "lazyvim.plugins.extras.util.mini-hipatterns" },

  -- Treesitter configuration for all your languages
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "typescript",
        "tsx",
        "javascript",
        "graphql",
        "prisma",
        "html",
        "css",
        "scss",
        "sql",
        "dockerfile",
        "yaml",
        "toml",
      })
    end,
  },

  -- LSP Configuration
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- TypeScript/JavaScript
        ts_ls = {
          settings = {
            typescript = {
              inlayHints = {
                includeInlayParameterNameHints = "all",
                includeInlayParameterNameHintsWhenArgumentMatchesName = false,
                includeInlayFunctionParameterTypeHints = true,
                includeInlayVariableTypeHints = true,
                includeInlayPropertyDeclarationTypeHints = true,
                includeInlayFunctionLikeReturnTypeHints = true,
                includeInlayEnumMemberValueHints = true,
              },
            },
          },
        },
        -- GraphQL
        graphql = {
          filetypes = { "graphql", "gql", "typescriptreact", "javascriptreact" },
        },
        -- Prisma
        prismals = {},
        -- Tailwind CSS
        tailwindcss = {
          filetypes = { "html", "css", "scss", "javascript", "javascriptreact", "typescript", "typescriptreact" },
        },
        -- ESLint
        eslint = {
          settings = {
            workingDirectories = { mode = "auto" },
          },
        },
      },
    },
  },

  -- Mason tool installer
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        -- TypeScript/JavaScript
        "typescript-language-server",
        "eslint-lsp",
        "prettier",
        "eslint_d",
        -- GraphQL
        "graphql-language-service-cli",
        -- Prisma
        "prisma-language-server",
        -- CSS/Tailwind
        "tailwindcss-language-server",
        "css-lsp",
        -- Formatters & Linters
        "prettierd",
        "stylelint-lsp",
        -- Other
        "sqlls",
      },
    },
  },

  -- Prisma syntax highlighting
  {
    "prisma/vim-prisma",
    ft = "prisma",
  },

  -- GraphQL syntax support
  {
    "jparise/vim-graphql",
    ft = { "graphql", "gql" },
  },

  -- Enhanced TypeScript support
  {
    "pmizio/typescript-tools.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
    opts = {
      settings = {
        separate_diagnostic_server = true,
        publish_diagnostic_on = "insert_leave",
        expose_as_code_action = "all",
        tsserver_file_preferences = {
          includeInlayParameterNameHints = "all",
          includeInlayFunctionParameterTypeHints = true,
          includeInlayVariableTypeHints = true,
          includeInlayPropertyDeclarationTypeHints = true,
          includeInlayFunctionLikeReturnTypeHints = true,
          includeInlayEnumMemberValueHints = true,
        },
      },
    },
  },

  -- Auto-close tags for JSX/TSX
  {
    "windwp/nvim-ts-autotag",
    event = "InsertEnter",
    opts = {},
  },

  -- Better formatting
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        javascript = { "prettierd", "prettier" },
        typescript = { "prettierd", "prettier" },
        javascriptreact = { "prettierd", "prettier" },
        typescriptreact = { "prettierd", "prettier" },
        css = { "prettierd", "prettier" },
        scss = { "prettierd", "prettier" },
        html = { "prettierd", "prettier" },
        json = { "prettierd", "prettier" },
        yaml = { "prettierd", "prettier" },
        graphql = { "prettierd", "prettier" },
        prisma = { "prisma" },
      },
    },
  },

  -- Package.json version lens
  {
    "vuki656/package-info.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    event = { "BufRead package.json" },
    opts = {},
  },

  -- HTTP REST client for testing GraphQL/REST APIs
  {
    "mistweaverco/kulala.nvim",
    ft = "http",
    keys = {
      { "<leader>rs", "<cmd>lua require('kulala').run()<cr>", desc = "Send HTTP request" },
      { "<leader>rt", "<cmd>lua require('kulala').toggle_view()<cr>", desc = "Toggle HTTP view" },
      { "<leader>rp", "<cmd>lua require('kulala').jump_prev()<cr>", desc = "Jump to previous request" },
      { "<leader>rn", "<cmd>lua require('kulala').jump_next()<cr>", desc = "Jump to next request" },
    },
    opts = {},
  },
}
