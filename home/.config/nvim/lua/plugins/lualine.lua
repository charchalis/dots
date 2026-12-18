return {
    {
        "nvim-lualine/lualine.nvim",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        config = function()
            local c = require("theme.colors")

            require("lualine").setup({
                options = {
                    theme = {
                        normal = {
                            a = { fg = c.bg, bg = c.orange, gui = "bold" },
                            b = { fg = c.fg, bg = c.surface },
                            c = { fg = c.gray, bg = c.bg },
                        },
                        insert = {
                            a = { fg = c.bg, bg = c.green, gui = "bold" },
                        },
                        visual = {
                            a = { fg = c.bg, bg = c.purple, gui = "bold" },
                        },
                        replace = {
                            a = { fg = c.bg, bg = c.red, gui = "bold" },
                        },
                        command = {
                            a = { fg = c.bg, bg = c.yellow, gui = "bold" },
                        },
                        inactive = {
                            a = { fg = c.gray, bg = c.bg },
                            b = { fg = c.gray, bg = c.bg },
                            c = { fg = c.gray, bg = c.bg },
                        },
                    },
                    component_separators = "",
                    section_separators = "",
                },
            })
        end,
    },
}
