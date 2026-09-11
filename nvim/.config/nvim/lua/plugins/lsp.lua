return {
    -- Mason tool installer
    {
        "mason-org/mason.nvim",
        opts = function(_, opts)
            opts.ensure_installed = opts.ensure_installed or {}
            vim.list_extend(opts.ensure_installed, {
                "ruff",
                "pyright",
                "stylua",
                "shfmt",
                "shellcheck",
            })
        end,
    },

    -- LSP Configuration with Ruff and Pyright smoothly harmonized
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                ruff = {
                    cmd_env = { RUFF_TRACE = "messages" },
                    init_options = {
                        settings = {
                            logLevel = "error",
                        },
                    },
                    keys = {
                        {
                            "<leader>co",
                            function()
                                vim.lsp.buf.code_action({
                                    apply = true,
                                    context = {
                                        only = { "source.organizeImports" },
                                        diagnostics = {},
                                    },
                                })
                            end,
                            desc = "Organize Imports (Ruff)",
                        },
                    },
                },
                pyright = {
                    settings = {
                        pyright = {
                            -- Disable Pyright's organize imports in favor of Ruff
                            disableOrganizeImports = true,
                        },
                        python = {
                            analysis = {
                                -- Use standard type checking; let ruff handle lint rules
                                typeCheckingMode = "standard",
                            },
                        },
                    },
                },
            },
            setup = {
                ruff = function()
                    if Snacks and Snacks.util and Snacks.util.lsp then
                        Snacks.util.lsp.on({ name = "ruff" }, function(_, client)
                            -- Pyright provides rich hover docstrings; avoid ruff overriding it
                            client.server_capabilities.hoverProvider = false
                        end)
                    end
                end,
            },
        },
    },
}
