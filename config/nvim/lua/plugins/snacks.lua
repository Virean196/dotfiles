vim.pack.add({ "https://github.com/folke/snacks.nvim" })

require("snacks").setup({
    explorer = { enabled = true },
    picker = { enabled = true },
})

local map = vim.keymap.set
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" })
map("n", "<leader>e", function()
    Snacks.explorer()
end, { desc = "File explorer" })
map("n", "<leader>ff", function()
    Snacks.picker.files()
end, { desc = "Find files" })
map("n", "<leader>fg", function()
    Snacks.picker.grep()
end, { desc = "Search text" })
map("n", "<leader>fk", function()
    Snacks.picker.keymaps()
end, { desc = "Find keymaps" })
