return {
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            preset = "helix", -- Bottom-right anchored floating command card
            delay = 150,      -- Quick, responsive popup
            win = {
                border = "rounded",
                padding = { 1, 2 },
                title = true,
                title_pos = "center",
            },
            spec = {
                { "<leader>f", group = "file / find", icon = "󰈞 " },
                { "<leader>b", group = "buffer", icon = "󰓩 " },
                { "<leader>c", group = "code / lsp / ruff", icon = "󰅩 " },
                { "<leader>s", group = "search / grep", icon = "󰍉 " },
                { "<leader>g", group = "git / lazygit", icon = "󰊢 " },
                { "<leader>gh", group = "git hunks", icon = "󰊢 " },
                { "<leader>u", group = "ui toggles", icon = "󰔡 " },
                { "<leader>x", group = "diagnostics", icon = "󰒡 " },
                { "<leader>q", group = "quit / session", icon = "󰗼 " },
                { "<leader><tab>", group = "tabs", icon = "󰓩 " },
                { "<leader>w", group = "windows", icon = "󱂬 " },
            },
        },
        keys = {
            {
                "<leader>?",
                function()
                    require("which-key").show({ global = true })
                end,
                desc = "All Keymaps (which-key)",
            },
        },
    },
}
