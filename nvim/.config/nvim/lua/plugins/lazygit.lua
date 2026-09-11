return {
    {
        "folke/snacks.nvim",
        opts = {
            lazygit = {
                configure = true,
                config = {
                    os = { editPreset = "nvim-remote" },
                    gui = {
                        nerdFontsVersion = "3",
                    },
                },
                win = {
                    style = "lazygit",
                    border = "rounded",
                    backdrop = 60,
                    width = 0.94,
                    height = 0.94,
                },
            },
        },
        init = function()
            -- User commands for convenience: :LazyGit and :Lazygit
            vim.api.nvim_create_user_command("LazyGit", function(args)
                local path = (args.args ~= "" and args.args) or nil
                if Snacks and Snacks.lazygit then
                    Snacks.lazygit({ cwd = path or LazyVim.root.git() })
                end
            end, { nargs = "?", complete = "dir", desc = "Open Lazygit (Root Dir)" })

            vim.api.nvim_create_user_command("Lazygit", function(args)
                local path = (args.args ~= "" and args.args) or nil
                if Snacks and Snacks.lazygit then
                    Snacks.lazygit({ cwd = path or LazyVim.root.git() })
                end
            end, { nargs = "?", complete = "dir", desc = "Open Lazygit (Root Dir)" })
        end,
        keys = {
            {
                "<leader>gg",
                function()
                    Snacks.lazygit({ cwd = LazyVim.root.git() })
                end,
                desc = "Lazygit (Root Dir)",
            },
            {
                "<leader>gG",
                function()
                    Snacks.lazygit()
                end,
                desc = "Lazygit (cwd)",
            },
            {
                "<leader>gf",
                function()
                    Snacks.lazygit.log_file()
                end,
                desc = "Lazygit Current File History",
            },
            {
                "<leader>gl",
                function()
                    Snacks.lazygit.log({ cwd = LazyVim.root.git() })
                end,
                desc = "Lazygit Log (Root Dir)",
            },
            {
                "<leader>gL",
                function()
                    Snacks.lazygit.log()
                end,
                desc = "Lazygit Log (cwd)",
            },
        },
    },
}
