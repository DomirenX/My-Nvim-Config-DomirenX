return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        opts = {
            flavour = "mocha",
            integrations = {
                telescope = true,
                treesitter = true,
                which_key = true,
                gitsigns = true,
            },
        },
        config = function(_, opts)
            require("catppuccin").setup(opts)
            vim.cmd.colorscheme("catppuccin")
        end,
    },

    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = {
                theme = "auto",
                section_separators = "",
                component_separators =  "",
            },
        },
    },

    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {},
        config = function(_, opts)
            local wk = require("which-key")
            wk.setup(opts)
            wk.add({
                { "<leader>f", group = "find" },
                { "<leader>s", group = "split" },
                { "<leader>g", group = "git" },
                { "<leader>l", group = "lsp" },
            })
        end,
    },

    {
        "lewis6991/gitsigns.nvim",
        event = "VeryLazy",
        opts = {},
    },
}
