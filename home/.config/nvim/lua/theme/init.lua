local c = require("theme.colors")

vim.cmd("highlight clear")
vim.o.background = "dark"
vim.o.termguicolors = true

local highlights = {
    Normal = { fg = c.fg, bg = c.bg },
    NormalFloat = { fg = c.fg, bg = c.surface },
    CursorLine = { bg = c.surface },
    LineNr = { fg = c.gray },
    CursorLineNr = { fg = c.yellow, bold = true },

    Comment = { fg = c.gray, italic = true },
    String = { fg = c.green },
    Function = { fg = c.blue },
    Keyword = { fg = c.red },
    Type = { fg = c.yellow },
    Constant = { fg = c.purple },
    Identifier = { fg = c.aqua },
    Statement = { fg = c.red },
    Operator = { fg = c.orange },

    Visual = { bg = c.surface },
    Search = { fg = c.bg, bg = c.yellow },
    IncSearch = { fg = c.bg, bg = c.orange },
    StatusLine = { fg = c.fg, bg = c.surface },
    VertSplit = { fg = c.gray },
}

for group, settings in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, settings)
end
