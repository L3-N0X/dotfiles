return {
    {
        "RRethy/nvim-base16",
        lazy = false,    -- Load immediately on startup
        priority = 1000, -- Highest priority before other plugins
        config = function()
            local function source_matugen()
                local matugen_path = os.getenv("HOME") .. "/.config/nvim/matugen.lua"
                local file, err = io.open(matugen_path, "r")

                if err ~= nil then
                    vim.cmd("colorscheme base16-default-dark")
                else
                    io.close(file)
                    dofile(matugen_path)
                end
            end

            -- Run immediately on startup
            source_matugen()

            -- Listen for Matugen's signal (pkill -SIGUSR1 nvim) to reload dynamically
            vim.api.nvim_create_autocmd("Signal", {
                pattern = "SIGUSR1",
                callback = function()
                    source_matugen()
                    pcall(function()
                        package.loaded["plugins.lualine"] = nil
                        package.loaded["lualine"] = nil
                        require("lazy.core.loader").reload("lualine.nvim")
                    end)
                end,
            })
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = function()
                local matugen_path = os.getenv("HOME") .. "/.config/nvim/matugen.lua"
                dofile(matugen_path)
            end,
        },
    },
}
