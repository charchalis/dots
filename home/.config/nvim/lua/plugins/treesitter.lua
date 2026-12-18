return {
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter").setup({
                ensure_installed = {
                    "lua",
                    "vim",
                    "vimdoc",
                    "bash",
                    "json",
                    "javascript",
                    "typescript",
                    "python",
                    "html",
                    "css",
                    "markdown",
                },
            })
        end,
    },
}
