vim.pack.add({ "https://github.com/folke/which-key.nvim" })

local wk = require("which-key")

wk.setup({
    preset = "helix", -- compact box in the bottom right
    delay = 300, -- ms to wait before showing
})

-- names for groups of keys
wk.add({
    { "<leader>f", group = "find" },
})

-- show every mapping for the current file
vim.keymap.set("n", "<leader>?", function()
    wk.show({ global = false })
end, { desc = "Buffer keymaps" })
