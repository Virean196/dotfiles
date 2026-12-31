vim.pack.add({ "https://github.com/akinsho/bufferline.nvim" })

require("bufferline").setup({
    options = {
        show_buffer_icons = false,
        show_buffer_close_icons = false,
    },
})

local map = vim.keymap.set
map("n", "<S-Left>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Previous buffer" })
map("n", "<S-Right>", "<cmd>BufferLineCycleNext<CR>", { desc = "Next buffer" })
map("n", "<leader>bd", function()
    Snacks.bufdelete()
end, { desc = "Close buffer" })
