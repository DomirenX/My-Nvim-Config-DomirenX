return {
    {
        "mason-org/mason.nvim",
        opts = {},
    },

    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            "mason-org/mason.nvim",
        },
        opts = {
            ensure_installed = {
                "lua_ls",
                "pyright",
                "ts_ls",
                "bashls",
                "jsonls",
                "html",
                "cssls",
            },
        },
    },

    {
        "neovim/nvim-lspconfig",
        config = function()
            local map = vim.keymap.set

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(args)
                    local bufnr = args.buf
                    local opts = { buffer = bufnr }

                    map("n", "gd", vim.lsp.buf.definition, opts)
                    map("n", "gr", vim.lsp.buf.references, opts)
                    map("n", "K", vim.lsp.buf.hover, opts)
                    map("n", "<leader>lr", vim.lsp.buf.rename, opts)
                    map("n", "<leader>la", vim.lsp.buf.code_action, opts)
                    map("n", "<leader>lf", function()
                        vim.lsp.buf.format({ async = true })
                    end, opts)
                end,
            })

            local capabilities = vim.lsp.protocol.make_client_capabilities()

            vim.lsp.config("lua_ls", {
                capabilities = capabilities,
                })

            vim.lsp.config("pyright", {
                capabilities = capabilities,
                })

            vim.lsp.config("ts_ls", {
                capabilities = capabilities,
                })

            vim.lsp.config("bashls", {
                capabilities = capabilities,
                })

            vim.lsp.config("jsonls", {
                capabilities = capabilities,
                })

            vim.lsp.config("html", {
                capabilities = capabilities,
                })

            vim.lsp.config("cssls", {
                capabilities = capabilities,
                })

            vim.lsp.enable("lua_ls")
            vim.lsp.enable("pyright")
            vim.lsp.enable("ts_ls")
            vim.lsp.enable("bashls")
            vim.lsp.enable("jsonls")
            vim.lsp.enable("html")
            vim.lsp.enable("cssls")
        end,
    },
}
