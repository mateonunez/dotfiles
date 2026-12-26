return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master", -- classic API; `main` branch dropped nvim-treesitter.configs
    build = ":TSUpdate",
    event = { "BufReadPre", "BufNewFile" },
    main  = "nvim-treesitter.configs", -- tells lazy to call .setup() on this module
    dependencies = {
      { "nvim-treesitter/nvim-treesitter-textobjects", branch = "master" },
    },
    opts  = {
      ensure_installed = {
        "lua", "luadoc",
        "typescript", "tsx", "javascript",
        "json", "jsonc",
        "yaml", "toml",
        "markdown", "markdown_inline",
        "bash",
        "dockerfile",
        "gitignore", "gitcommit",
        "html", "css",
        "rust",
        "python",
      },
      auto_install = true,
      highlight  = { enable = true },
      indent     = { enable = true },
      incremental_selection = {
        enable = true,
        keymaps = {
          -- <C-space> / <bs>: normal-mode Ctrl combos, unaffected by Colemak noremap
          init_selection   = "<C-space>",
          node_incremental = "<C-space>",
          node_decremental = "<bs>",
        },
      },
      textobjects = {
        select = {
          enable    = true,
          lookahead = true,
          keymaps   = {
            ["ae"] = "@function.outer",
            ["le"] = "@function.inner",
            ["ac"] = "@class.outer",
            ["lc"] = "@class.inner",
            ["ab"] = "@block.outer",
            ["lb"] = "@block.inner",
            ["aa"] = "@parameter.outer",
            ["la"] = "@parameter.inner",
          },
        },
        move = {
          enable              = true,
          set_jumps           = true,
          goto_next_start     = {
            ["]e"] = "@function.outer",
            ["]c"] = "@class.outer",
          },
          goto_previous_start = {
            ["[e"] = "@function.outer",
            ["[c"] = "@class.outer",
          },
        },
      },
    },
  },
}
