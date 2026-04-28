return {
  "rebelot/kanagawa.nvim",
  priority = 1000,
  config = function()
    require("kanagawa").setup({
      compile = false,
      undercurl = true,
      commentStyle = { italic = true },
      functionStyle = {},
      keywordStyle = { italic = true },
      statementStyle = { bold = true },
      typeStyle = {},
      transparent = true, -- Weztermの透明度に合わせる
      dimInactive = false,
      terminalColors = true,
      colors = {
        theme = {
          all = {
            ui = {
              bg_gutter = "none", -- 行番号の背景を透明に
            },
          },
        },
      },
      overrides = function(colors)
        local theme = colors.theme
        return {
          -- 透明な背景設定
          NormalFloat = { bg = "none" },
          FloatBorder = { bg = "none" },
          FloatTitle = { bg = "none" },

          -- Telescope用の透明設定
          TelescopeNormal = { bg = "none" },
          TelescopeBorder = { bg = "none" },
          TelescopePromptNormal = { bg = "none" },
          TelescopePromptBorder = { bg = "none" },
          TelescopeResultsNormal = { bg = "none" },
          TelescopeResultsBorder = { bg = "none" },
          TelescopePreviewNormal = { bg = "none" },
          TelescopePreviewBorder = { bg = "none" },

          -- nvim-treeの透明設定
          NvimTreeNormal = { bg = "none" },
          NvimTreeNormalNC = { bg = "none" },

          -- サイドバー・ステータスライン
          NormalDark = { fg = theme.ui.fg_dim, bg = "none" },
          LazyNormal = { bg = "none" },
          MasonNormal = { bg = "none" },

          -- Popup menu
          Pmenu = { fg = theme.ui.shade0, bg = "none", blend = 0 },
          PmenuSel = { fg = "none", bg = theme.ui.bg_p2 },
          PmenuSbar = { bg = theme.ui.bg_m1 },
          PmenuThumb = { bg = theme.ui.bg_p2 },
        }
      end,
      theme = "wave", -- wave, dragon, lotus から選択
      background = {
        dark = "wave",
        light = "lotus",
      },
    })
    vim.cmd("colorscheme kanagawa")
  end,
}
