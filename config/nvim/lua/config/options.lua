local o = vim.o -- short alias for "options"

o.number = true -- line numbers
o.relativenumber = true -- others count from the cursor, handy for 5j
o.clipboard = "unnamedplus" -- use the system clipboard
o.expandtab = true -- Tab inserts spaces
o.shiftwidth = 4 -- indent width
o.tabstop = 4 -- how wide a tab character looks
o.ignorecase = true -- searches ignore case...
o.smartcase = true -- ...unless you type a capital
o.undofile = true -- undo survives closing the file
o.scrolloff = 8 -- keep 8 lines around the cursor

vim.cmd.colorscheme("quiet")

local hl = function(group, opts) -- small shortcut
    vim.api.nvim_set_hl(0, group, opts)
end

-- floating windows (pickers, explorer, which-key, docs)
hl("NormalFloat", { fg = "#c0c0c0", bg = "#000000" })
hl("FloatBorder", { fg = "#555555", bg = "#000000" })
hl("FloatTitle", { fg = "#ffffff", bg = "#000000", bold = true })

-- completion menu
hl("Pmenu", { fg = "#c0c0c0", bg = "#111111" })
hl("PmenuSel", { fg = "#000000", bg = "#ffffff" })

-- current line and selected text
hl("CursorLine", { bg = "#2a2a2a" })
hl("Visual", { bg = "#3a3a3a" })

hl("Normal", { fg = "#ffffff", bg = "#141419" })
hl("Comment", { fg = "#666666", italic = true })
hl("Keyword", { fg = "#ffffff", bold = true })
hl("Statement", { fg = "#ffffff", bold = true }) -- if, for, return
hl("Function", { fg = "#8fb3d9" }) -- blue
hl("String", { fg = "#a3be8c" }) -- green
hl("Type", { fg = "#d9c38f" }) -- sand
hl("Number", { fg = "#c9a0c9" }) -- mauve
hl("Constant", { fg = "#c9a0c9" })
