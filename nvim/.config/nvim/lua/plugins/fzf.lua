return {
    {
        "ibhagwan/fzf-lua",
        opts = {
            winopts = {
                height = 0.85,
                width = 0.85,
                border = "rounded",
                preview = {
                    border = "rounded",
                    layout = "flex",
                    horizontal = "right:50%",
                },
            },
            keymap = {
                builtin = {
                    ["<c-d>"] = "preview-page-down",
                    ["<c-u>"] = "preview-page-up",
                },
                fzf = {
                    ["ctrl-d"] = "preview-page-down",
                    ["ctrl-u"] = "preview-page-up",
                },
            },
            fzf_opts = {
                ["--no-scrollbar"] = "",
                ["--layout"] = "reverse",
            },
        },
    },
}
