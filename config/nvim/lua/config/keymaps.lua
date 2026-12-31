local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>") -- clear search highlight
map("n", "<leader>w", "<cmd>write<CR>") -- Space w saves

-- PT keyboard: < and > act as [ and ]

map({ "n", "x", "o" }, "<", "[", { remap = true })
map({ "n", "x", "o" }, ">", "]", { remap = true })
