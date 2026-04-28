return {
  "akinsho/bufferline.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  version = "*",
  opts = {
    options = {
      mode = "tabs",
      separator_style = "thin",
    },
    highlights = {
      fill = { bg = "none" },
      background = { bg = "none" },
      tab = { bg = "none" },
      tab_selected = { bg = "none" },
      tab_separator = { bg = "none" },
      tab_separator_selected = { bg = "none" },
      buffer_visible = { bg = "none" },
      buffer_selected = { bg = "none", bold = true, italic = false },
      separator = { bg = "none" },
      separator_selected = { bg = "none" },
      separator_visible = { bg = "none" },
      close_button = { bg = "none" },
      close_button_visible = { bg = "none" },
      close_button_selected = { bg = "none" },
    },
  },
}
