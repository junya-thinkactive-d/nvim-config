return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local lualine = require("lualine")
    local lazy_status = require("lazy.status")

    -- Kanagawaテーマの色
    local colors = {
      sumiInk = "#1F1F28",
      waveBlue = "#223249",
      waveBlue2 = "#2D4F67",
      fujiWhite = "#DCD7BA",
      oldWhite = "#C8C093",
      surimiOrange = "#FFA066",
      springGreen = "#98BB6C",
      sakuraPink = "#D27E99",
      crystalBlue = "#7E9CD8",
      waveAqua = "#6A9589",
      peachRed = "#E46876",
      carpYellow = "#E6C384",
    }

    local kanagawa_theme = {
      normal = {
        a = { bg = colors.crystalBlue, fg = colors.sumiInk, gui = "bold" },
        b = { bg = "none", fg = colors.fujiWhite },
        c = { bg = "none", fg = colors.oldWhite },
      },
      insert = {
        a = { bg = colors.springGreen, fg = colors.sumiInk, gui = "bold" },
        b = { bg = "none", fg = colors.fujiWhite },
        c = { bg = "none", fg = colors.oldWhite },
      },
      visual = {
        a = { bg = colors.sakuraPink, fg = colors.sumiInk, gui = "bold" },
        b = { bg = "none", fg = colors.fujiWhite },
        c = { bg = "none", fg = colors.oldWhite },
      },
      command = {
        a = { bg = colors.carpYellow, fg = colors.sumiInk, gui = "bold" },
        b = { bg = "none", fg = colors.fujiWhite },
        c = { bg = "none", fg = colors.oldWhite },
      },
      replace = {
        a = { bg = colors.peachRed, fg = colors.sumiInk, gui = "bold" },
        b = { bg = "none", fg = colors.fujiWhite },
        c = { bg = "none", fg = colors.oldWhite },
      },
      inactive = {
        a = { bg = "none", fg = colors.oldWhite, gui = "bold" },
        b = { bg = "none", fg = colors.oldWhite },
        c = { bg = "none", fg = colors.oldWhite },
      },
    }

    lualine.setup({
      options = {
        theme = kanagawa_theme,
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
      },
      sections = {
        lualine_x = {
          {
            lazy_status.updates,
            cond = lazy_status.has_updates,
            color = { fg = colors.surimiOrange },
          },
          { "encoding" },
          { "fileformat", symbols = { unix = "" } },
          { "filetype" },
        },
      },
    })
  end,
}
