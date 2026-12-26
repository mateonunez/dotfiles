-- Disable the defaults before the plugin loads so the z mappings own surround actions.
return {
  {
    "kylechui/nvim-surround",
    version = "*",
    event   = "VeryLazy",
    init    = function()
      vim.g.nvim_surround_no_mappings = true
    end,
    config  = function()
      require("nvim-surround").setup()

      local map = function(mode, lhs, plug, desc)
        vim.keymap.set(mode, lhs, plug, { remap = true, silent = true, desc = desc })
      end

      map("n", "za",      "<Plug>(nvim-surround-normal)",          "Surround: add around motion")
      map("n", "zaa",     "<Plug>(nvim-surround-normal-cur)",      "Surround: add around current line")
      map("n", "zA",      "<Plug>(nvim-surround-normal-line)",     "Surround: add around motion (new lines)")
      map("n", "zAA",     "<Plug>(nvim-surround-normal-cur-line)", "Surround: add around current line (new lines)")
      map("x", "Z",       "<Plug>(nvim-surround-visual)",          "Surround: add around selection")
      map("x", "gZ",      "<Plug>(nvim-surround-visual-line)",     "Surround: add around selection (new lines)")
      map("n", "zx",      "<Plug>(nvim-surround-delete)",          "Surround: delete")
      map("n", "zc",      "<Plug>(nvim-surround-change)",          "Surround: change")
      map("n", "zC",      "<Plug>(nvim-surround-change-line)",     "Surround: change (new lines)")
      map("i", "<C-g>z",  "<Plug>(nvim-surround-insert)",          "Surround: insert")
      map("i", "<C-g>Z",  "<Plug>(nvim-surround-insert-line)",     "Surround: insert (new lines)")
    end,
  },
}
