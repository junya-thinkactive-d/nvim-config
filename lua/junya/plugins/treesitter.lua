return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    -- パーサーをインストール（TypeScript/React/Next/Nest, Go, Python, Rust, C++, Tailwind 等）
    require("nvim-treesitter").install({
      "json",
      "javascript",
      "typescript",
      "tsx",
      "yaml",
      "html",
      "css",
      "prisma",
      "markdown",
      "markdown_inline",
      "svelte",
      "graphql",
      "bash",
      "lua",
      "vim",
      "dockerfile",
      "gitignore",
      "query",
      "vimdoc",
      "c",
      "cpp",   -- C++
      "go",    -- Go
      "python", -- Python
      "rust",  -- Rust
    })

    -- ハイライトを有効化（インデントは無効）
    -- Treesitter の indent は return { の直後で o を押した際など、
    -- ブレース内の改行で正しくインデントされない既知の不具合があるため無効化。
    -- 従来の autoindent / 言語デフォルトのインデントが使われます。
    vim.api.nvim_create_autocmd("FileType", {
      callback = function()
        pcall(vim.treesitter.start)
      end,
    })

    -- bashパーサーをzshに適用
    vim.treesitter.language.register("bash", "zsh")

    -- Incremental selection（手動実装）
    local function get_node_at_cursor()
      local cursor = vim.api.nvim_win_get_cursor(0)
      local row, col = cursor[1] - 1, cursor[2]
      local parser = vim.treesitter.get_parser(0, nil, { error = false })
      if not parser then return nil end
      local tree = parser:parse()[1]
      if not tree then return nil end
      return tree:root():named_descendant_for_range(row, col, row, col)
    end

    local current_node = nil

    local function init_selection()
      current_node = get_node_at_cursor()
      if current_node then
        local sr, sc, er, ec = current_node:range()
        vim.api.nvim_win_set_cursor(0, { sr + 1, sc })
        vim.cmd("normal! v")
        vim.api.nvim_win_set_cursor(0, { er + 1, ec - 1 })
      end
    end

    local function node_incremental()
      if not current_node then
        init_selection()
        return
      end
      local parent = current_node:parent()
      if parent then
        current_node = parent
        local sr, sc, er, ec = current_node:range()
        vim.cmd("normal! \027") -- ESC
        vim.api.nvim_win_set_cursor(0, { sr + 1, sc })
        vim.cmd("normal! v")
        vim.api.nvim_win_set_cursor(0, { er + 1, ec - 1 })
      end
    end

    local function node_decremental()
      if not current_node then return end
      local child = current_node:named_child(0)
      if child then
        current_node = child
        local sr, sc, er, ec = current_node:range()
        vim.cmd("normal! \027") -- ESC
        vim.api.nvim_win_set_cursor(0, { sr + 1, sc })
        vim.cmd("normal! v")
        vim.api.nvim_win_set_cursor(0, { er + 1, ec - 1 })
      end
    end

    -- キーマップ設定
    vim.keymap.set("n", "<C-Space>", init_selection, { desc = "Init treesitter selection" })
    vim.keymap.set("v", "<C-Space>", node_incremental, { desc = "Increment treesitter selection" })
    vim.keymap.set("v", "<BS>", node_decremental, { desc = "Decrement treesitter selection" })
  end,
}
