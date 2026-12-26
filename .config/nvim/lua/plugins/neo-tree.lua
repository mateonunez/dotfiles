return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    keys = {
      { "<leader>b", "<cmd>Neotree toggle<cr>", desc = "Toggle Neo-tree" },
    },
    opts = {
      close_if_last_window = true,
      window = {
        width = 35,
        mappings = {
          -- Non-recursive i → l cannot trigger another mapping. Bind both here.
          ["i"]     = "open",
          ["l"]     = "open",
          ["h"]     = "close_node",

          ["<space>"]   = { "toggle_node", nowait = false },
          ["<cr>"]      = "open",
          ["q"]         = "close_window",
          ["<esc>"]     = "cancel",
          ["R"]         = "refresh",
          ["?"]         = "show_help",
          [">"]         = "next_source",
          ["<"]         = "prev_source",
          ["z"]         = "close_all_nodes",

          ["a"]     = { "add", config = { show_path = "relative" } },
          ["A"]     = "add_directory",
          ["c"]     = "copy",
          ["m"]     = "move",
          ["x"]     = "cut_to_clipboard",
          ["<del>"] = "delete",

          ["e"]     = "none",
          ["d"]     = "none",
          ["r"]     = "none",
          ["s"]     = "none",
          ["t"]     = "none",
          ["y"]     = "none",
          ["p"]     = "none",
          ["u"]     = "none",
        },
      },
      filesystem = {
        window = {
          mappings = {
            ["f"]     = "none",
            ["/"]     = "fuzzy_finder",
            ["<bs>"]  = "navigate_up",
            ["."]     = "set_root",
            ["H"]     = "toggle_hidden",
            ["[g"]    = "prev_git_modified",
            ["]g"]    = "next_git_modified",
          },
        },
        filtered_items = {
          visible        = true,
          hide_dotfiles  = false,
          hide_gitignored = true,
        },
        follow_current_file    = { enabled = true },
        use_libuv_file_watcher = true,
      },
    },
  },
}
