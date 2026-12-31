vim.g.mapleader = " "

-- settings
require("config.options")
require("config.keymaps")

-- Plugins
require("plugins.treesitter")
require("plugins.snacks")
require("plugins.lsp")
require("plugins.format")
require("plugins.which-key")
require("plugins.bufferline")
