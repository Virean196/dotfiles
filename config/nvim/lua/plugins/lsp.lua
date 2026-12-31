vim.pack.add({ "https://github.com/neovim/nvim-lspconfig" })

-- tell lua_ls that "vim" exists, so it stops warning about it
vim.lsp.config("lua_ls", {
    settings = { Lua = { diagnostics = { globals = { "vim" } } } },
})

vim.lsp.enable({ "gopls", "pyright", "lua_ls", "sqls" })

-- show error messages at the end of the line
vim.diagnostic.config({ virtual_text = true })

-- runs each time a server attaches to a file
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(event)
        vim.lsp.completion.enable(true, event.data.client_id, event.buf, { autotrigger = true })
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = event.buf })
    end,
})

-- don't insert a suggestion until you choose it
vim.o.completeopt = "menuone,noselect,popup"
