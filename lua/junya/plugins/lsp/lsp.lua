return {
  "hrsh7th/cmp-nvim-lsp",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    { "antosha417/nvim-lsp-file-operations", config = true },
    { "folke/lazydev.nvim", opts = {} },
  },
  -- capabilities は lspconfig.lua で lspconfig 各サーバーに渡しているため、ここでは何もしない
  config = function() end,
}
