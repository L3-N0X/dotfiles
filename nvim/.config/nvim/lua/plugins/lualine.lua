-- Transparent Lualine theme synchronized with Matugen colors
local function get_matugen_lualine_theme()
    local get_hl_hex = function(name, attr, fallback)
        local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
        if hl and hl[attr] then
            return string.format("#%06x", hl[attr])
        end
        return fallback
    end

    local fg = get_hl_hex("Normal", "fg", "#e1e4da")
    local primary = get_hl_hex("CursorLineNr", "fg", "#a4d396")
    local secondary = get_hl_hex("WhichKeyGroup", "fg", "#bbcbb2")
    local tertiary = get_hl_hex("DiagnosticWarn", "fg", "#bcebef")
    local error_col = get_hl_hex("DiagnosticError", "fg", "#ffb4ab")
    local outline = get_hl_hex("LineNr", "fg", "#8d9387")
    local bg_dark = "#11140f"

    return {
        normal = {
            a = { fg = bg_dark, bg = primary, gui = "bold" },
            b = { fg = fg, bg = "NONE" },
            c = { fg = fg, bg = "NONE" },
        },
        insert = {
            a = { fg = bg_dark, bg = tertiary, gui = "bold" },
            b = { fg = fg, bg = "NONE" },
            c = { fg = fg, bg = "NONE" },
        },
        visual = {
            a = { fg = bg_dark, bg = secondary, gui = "bold" },
            b = { fg = fg, bg = "NONE" },
            c = { fg = fg, bg = "NONE" },
        },
        replace = {
            a = { fg = bg_dark, bg = error_col, gui = "bold" },
            b = { fg = fg, bg = "NONE" },
            c = { fg = fg, bg = "NONE" },
        },
        command = {
            a = { fg = bg_dark, bg = secondary, gui = "bold" },
            b = { fg = fg, bg = "NONE" },
            c = { fg = fg, bg = "NONE" },
        },
        inactive = {
            a = { fg = outline, bg = "NONE" },
            b = { fg = outline, bg = "NONE" },
            c = { fg = outline, bg = "NONE" },
        },
    }
end

return {
    {
        "nvim-lualine/lualine.nvim",
        opts = function(_, opts)
            opts.options = opts.options or {}
            opts.options.theme = get_matugen_lualine_theme()
            opts.options.component_separators = { left = "│", right = "│" }
            opts.options.section_separators = { left = "", right = "" }
        end,
    },
}
