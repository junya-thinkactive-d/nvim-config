-- Neovim 0.11+ の vim.lsp.config API を使用（require('lspconfig') は非推奨）
-- nvim-lspconfig は lsp/*.lua のデフォルト設定を提供するためプラグインとして残す
return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",
  },
  config = function()
    local cmp_nvim_lsp = require("cmp_nvim_lsp")
    local capabilities = cmp_nvim_lsp.default_capabilities()

    -- 共通: capabilities を上書きして有効化
    local function enable_server(name, overrides)
      vim.lsp.config(name, vim.tbl_deep_extend("force", { capabilities = capabilities }, overrides or {}))
      vim.lsp.enable(name)
    end

    -- TypeScript / JavaScript (React, Next.js, Nest.js) — ts_ls を使用（tsserver は非推奨）
    enable_server("ts_ls")

    -- HTML, CSS, Tailwind, Lua, GraphQL, Emmet, Prisma, Python, ESLint, Go, Rust, C/C++
    enable_server("html")
    enable_server("cssls")
    enable_server("tailwindcss")
    enable_server("lua_ls")
    enable_server("graphql")
    enable_server("emmet_ls")
    enable_server("prismals")
    enable_server("pyright")
    enable_server("eslint")
    enable_server("gopls")
    enable_server("rust_analyzer")
    enable_server("clangd")

    -- LSP キーマップ
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("JunyaLspKeymaps", { clear = true }),
      callback = function(ev)
        local opts = { buffer = ev.buf }
        local map = vim.keymap.set

        map("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Go to definition" }))
        map("n", "gD", vim.lsp.buf.declaration, vim.tbl_extend("force", opts, { desc = "Go to declaration" }))
        map("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "Go to references" }))
        map("n", "gi", vim.lsp.buf.implementation, vim.tbl_extend("force", opts, { desc = "Go to implementation" }))
        map("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Hover documentation" }))
        map("n", "<C-k>", vim.lsp.buf.signature_help, vim.tbl_extend("force", opts, { desc = "Signature help" }))
        map("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "Rename symbol" }))
        map("n", "<leader>ca", vim.lsp.buf.code_action, vim.tbl_extend("force", opts, { desc = "Code action" }))
        map("n", "<leader>cf", function()
          vim.lsp.buf.format({ async = true })
        end, vim.tbl_extend("force", opts, { desc = "Format buffer" }))
        map("x", "<leader>cf", function()
          vim.lsp.buf.format({ async = true })
        end, vim.tbl_extend("force", opts, { desc = "Format selection" }))
      end,
    })
  end,
}
