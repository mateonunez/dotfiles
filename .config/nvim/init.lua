-- Set leaders before loading any mappings.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("config.options")
require("config.keymaps")
require("config.gwm")
require("config.lazy")
