vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

require("conform").setup({
    -- which formatter to use per file type
    formatters_by_ft = {
        go = { "goimports" },
        python = { "ruff_format" },
        lua = { "stylua" },
    },
    -- run when you save
    format_on_save = {
        timeout_ms = 1000, -- give up if it takes over a second
        lsp_format = "fallback", -- no formatter listed? ask the LSP
    },
})
