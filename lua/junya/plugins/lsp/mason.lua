return {
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      -- list of servers for mason to install
      -- TypeScript/React/Next.js/Nest.js, Go, Python, Rust, Tailwind, C++
      ensure_installed = {
        "ts_ls",        -- TypeScript / JavaScript
        "html",
        "cssls",
        "tailwindcss",
        "lua_ls",
        "graphql",
        "emmet_ls",
        "prismals",     -- Prisma
        "pyright",      -- Python
        "eslint",
        "gopls",        -- Go
        "rust_analyzer", -- Rust
        "clangd",       -- C / C++
      },
    },
    dependencies = {
      {
        "williamboman/mason.nvim",
        opts = {
          ui = {
            icons = {
              package_installed = "✓",
              package_pending = "➜",
              package_uninstalled = "✗",
            },
          },
        },
      },
      "neovim/nvim-lspconfig",
    },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = {
      ensure_installed = {
        "prettier",     -- JS/TS/React/CSS formatter
        "stylua",       -- Lua formatter
        "ruff",         -- Python formatter + linter (Black/isort 互換、Mason で安定してインストール可能)
        "pylint",       -- Python linter (必要に応じて)
        "eslint_d",     -- ESLint
        "rustfmt",      -- Rust formatter
        "clang-format", -- C/C++ formatter
        "goimports",    -- Go formatter
      },
    },
    dependencies = {
      "williamboman/mason.nvim",
    },
  },
}
