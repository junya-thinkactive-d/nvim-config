-- フォーマッター統合（Prettier, stylua, ruff, rustfmt, clang-format, goimports 等）
return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  opts = {
    formatters_by_ft = {
      -- JavaScript / TypeScript / React / Next.js / Nest.js
      javascript = { "prettier" },
      javascriptreact = { "prettier" },
      typescript = { "prettier" },
      typescriptreact = { "prettier" },
      json = { "prettier" },
      jsonc = { "prettier" },
      html = { "prettier" },
      css = { "prettier" },
      scss = { "prettier" },
      markdown = { "prettier" },
      -- Lua
      lua = { "stylua" },
      -- Python（ruff = Black 互換フォーマット + isort 互換 import 整列、Mason でインストール可能）
      python = { "ruff_format" },
      -- Rust
      rust = { "rustfmt" },
      -- C / C++
      c = { "clang-format" },
      cpp = { "clang-format" },
      -- Go
      go = { "goimports" },
    },
    format_on_save = {
      timeout_ms = 3000,
      lsp_fallback = true, -- LSP の format にフォールバック
    },
  },
  config = function(_, opts)
    require("conform").setup(opts)
  end,
}
