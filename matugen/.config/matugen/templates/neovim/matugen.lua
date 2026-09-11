-- ==========================================================================
-- 1. BASE16 PALETTE INITIALIZATION (Material You / Matugen)
-- ==========================================================================
-- Generated automatically by matugen.
-- Base16 mapping using high-contrast, vibrant Material You tokens.
require('base16-colorscheme').setup({
    base00 = "{{colors.background.default.hex}}",                 -- Default Background (stripped for transparency)
    base01 = "{{colors.surface_container.default.hex}}",           -- Lighter Background (status bars, line highlights)
    base02 = "{{colors.surface_container_highest.default.hex}}",   -- Selection Background
    base03 = "{{colors.outline.default.hex}}",                     -- Comments, Line Numbers (readable warm tone)
    base04 = "{{colors.on_surface_variant.default.hex}}",          -- Secondary foreground / Status line text
    base05 = "{{colors.on_surface.default.hex}}",                  -- Default Foreground (bright, crisp, readable)
    base06 = "{{colors.on_surface.default.hex}}",                  -- Light Foreground
    base07 = "{{colors.surface_bright.default.hex}}",              -- Bright Background / Text

    -- Syntax accents (Tone 80/90 high-contrast colors, never dark container colors)
    base08 = "{{colors.error.default.hex}}",                       -- Variables / Tags / Errors / Diff Deleted (Coral Red)
    base09 = "{{colors.tertiary_fixed.default.hex}}",              -- Constants / Numbers / Booleans (Ice Cyan)
    base0A = "{{colors.primary_fixed.default.hex}}",               -- Classes / Types / Structure (Bright Mint Gold)
    base0B = "{{colors.secondary_fixed.default.hex}}",             -- Strings / Diff Inserted (Soft Sage)
    base0C = "{{colors.tertiary.default.hex}}",                    -- Regex / Escape / Delimiters / Operators (Cyan Aqua)
    base0D = "{{colors.primary.default.hex}}",                     -- Functions / Methods (Vivid Primary)
    base0E = "{{colors.secondary.default.hex}}",                   -- Keywords / Storage / Control Flow (Crisp Secondary)
    base0F = "{{colors.tertiary_fixed_dim.default.hex}}",          -- Special / Delimiters / Special Char
})

vim.g.colors_name = "matugen"

-- ==========================================================================
-- 2. TRANSPARENCY & UI HIGHLIGHTS
-- ==========================================================================
local set_hl = vim.api.nvim_set_hl

-- Main editor transparency
set_hl(0, 'Normal',       { fg = '{{colors.on_surface.default.hex}}', bg = 'NONE', ctermbg = 'NONE' })
set_hl(0, 'NormalNC',     { fg = '{{colors.on_surface.default.hex}}', bg = 'NONE', ctermbg = 'NONE' })
set_hl(0, 'NormalFloat',  { fg = '{{colors.on_surface.default.hex}}', bg = 'NONE', ctermbg = 'NONE' })
set_hl(0, 'FloatBorder',  { fg = '{{colors.outline.default.hex}}', bg = 'NONE', ctermbg = 'NONE' })
set_hl(0, 'FloatTitle',   { fg = '{{colors.primary.default.hex}}', bg = 'NONE', bold = true })
set_hl(0, 'SignColumn',   { fg = '{{colors.outline.default.hex}}', bg = 'NONE', ctermbg = 'NONE' })
set_hl(0, 'FoldColumn',   { fg = '{{colors.outline.default.hex}}', bg = 'NONE', ctermbg = 'NONE' })
set_hl(0, 'LineNr',       { fg = '{{colors.outline.default.hex}}', bg = 'NONE', ctermbg = 'NONE' })
set_hl(0, 'CursorLineNr', { fg = '{{colors.primary.default.hex}}', bg = 'NONE', bold = true })
set_hl(0, 'NonText',      { fg = '{{colors.surface_container_highest.default.hex}}', bg = 'NONE' })
set_hl(0, 'EndOfBuffer',  { fg = '{{colors.surface_container_highest.default.hex}}', bg = 'NONE' })
set_hl(0, 'MsgArea',      { fg = '{{colors.on_surface.default.hex}}', bg = 'NONE' })

-- Splits and Windows
set_hl(0, 'VertSplit',    { fg = '{{colors.outline_variant.default.hex}}', bg = 'NONE' })
set_hl(0, 'WinSeparator', { fg = '{{colors.outline_variant.default.hex}}', bg = 'NONE' })
set_hl(0, 'StatusLine',   { fg = '{{colors.on_surface.default.hex}}', bg = 'NONE' })
set_hl(0, 'StatusLineNC', { fg = '{{colors.outline.default.hex}}', bg = 'NONE' })
set_hl(0, 'WinBar',       { fg = '{{colors.on_surface.default.hex}}', bg = 'NONE' })
set_hl(0, 'WinBarNC',     { fg = '{{colors.outline.default.hex}}', bg = 'NONE' })

-- Cursor and Selection
set_hl(0, 'CursorLine',   { bg = '{{colors.surface_container_low.default.hex}}' })
set_hl(0, 'CursorColumn', { bg = '{{colors.surface_container_low.default.hex}}' })
set_hl(0, 'ColorColumn',  { bg = '{{colors.surface_container_low.default.hex}}' })
set_hl(0, 'Visual',       { bg = '{{colors.surface_container_highest.default.hex}}', fg = '{{colors.on_surface.default.hex}}' })
set_hl(0, 'VisualNOS',    { bg = '{{colors.surface_container_high.default.hex}}' })

-- Search
set_hl(0, 'Search',       { bg = '{{colors.surface_container_high.default.hex}}', fg = '{{colors.primary.default.hex}}', bold = true })
set_hl(0, 'IncSearch',    { bg = '{{colors.primary.default.hex}}', fg = '{{colors.on_primary.default.hex}}', bold = true })
set_hl(0, 'CurSearch',    { bg = '{{colors.primary.default.hex}}', fg = '{{colors.on_primary.default.hex}}', bold = true })

-- Completion Popups (Pmenu)
set_hl(0, 'Pmenu',        { fg = '{{colors.on_surface.default.hex}}', bg = '{{colors.surface_container.default.hex}}' })
set_hl(0, 'PmenuSel',     { fg = '{{colors.on_primary.default.hex}}', bg = '{{colors.primary.default.hex}}', bold = true })
set_hl(0, 'PmenuSbar',    { bg = '{{colors.surface_container_highest.default.hex}}' })
set_hl(0, 'PmenuThumb',   { bg = '{{colors.outline.default.hex}}' })
set_hl(0, 'PmenuBorder',  { fg = '{{colors.outline.default.hex}}', bg = '{{colors.surface_container.default.hex}}' })

-- Trees & File Explorers
set_hl(0, 'NeoTreeNormal',       { fg = '{{colors.on_surface.default.hex}}', bg = 'NONE' })
set_hl(0, 'NeoTreeNormalNC',     { fg = '{{colors.on_surface.default.hex}}', bg = 'NONE' })
set_hl(0, 'NeoTreeEndOfBuffer',  { fg = '{{colors.surface_container_highest.default.hex}}', bg = 'NONE' })
set_hl(0, 'NeoTreeWinSeparator', { fg = '{{colors.outline_variant.default.hex}}', bg = 'NONE' })

-- WhichKey Popups & Command Guide
set_hl(0, 'WhichKey',          { fg = '{{colors.primary.default.hex}}', bold = true })
set_hl(0, 'WhichKeyGroup',     { fg = '{{colors.secondary.default.hex}}', bold = true })
set_hl(0, 'WhichKeyDesc',      { fg = '{{colors.on_surface.default.hex}}' })
set_hl(0, 'WhichKeySeparator', { fg = '{{colors.outline.default.hex}}' })
set_hl(0, 'WhichKeyNormal',    { fg = '{{colors.on_surface.default.hex}}', bg = 'NONE' })
set_hl(0, 'WhichKeyBorder',    { fg = '{{colors.outline.default.hex}}', bg = 'NONE' })
set_hl(0, 'WhichKeyTitle',     { fg = '{{colors.primary.default.hex}}', bg = 'NONE', bold = true })

-- Fuzzy Finders (FzfLua / Snacks Picker)
set_hl(0, 'FzfLuaNormal',      { fg = '{{colors.on_surface.default.hex}}', bg = 'NONE' })
set_hl(0, 'FzfLuaBorder',      { fg = '{{colors.outline.default.hex}}', bg = 'NONE' })
set_hl(0, 'FzfLuaTitle',       { fg = '{{colors.primary.default.hex}}', bg = 'NONE', bold = true })
set_hl(0, 'FzfLuaCursorLine',  { bg = '{{colors.surface_container_high.default.hex}}', fg = '{{colors.primary.default.hex}}' })
set_hl(0, 'SnacksPickerNormal', { fg = '{{colors.on_surface.default.hex}}', bg = 'NONE' })
set_hl(0, 'SnacksPickerBorder', { fg = '{{colors.outline.default.hex}}', bg = 'NONE' })

-- Git Signs
set_hl(0, 'GitSignsAdd',    { fg = '{{colors.primary.default.hex}}', bg = 'NONE' })
set_hl(0, 'GitSignsChange', { fg = '{{colors.secondary.default.hex}}', bg = 'NONE' })
set_hl(0, 'GitSignsDelete', { fg = '{{colors.error.default.hex}}', bg = 'NONE' })

-- Indent Guides & Line Guides (Snacks, IBL, mini.indentscope)
set_hl(0, 'SnacksIndent',          { fg = '{{colors.surface_container_highest.default.hex}}', bg = 'NONE' })
set_hl(0, 'SnacksIndentScope',     { fg = '{{colors.outline_variant.default.hex}}', bg = 'NONE' })
set_hl(0, 'SnacksIndentChunk',     { fg = '{{colors.outline_variant.default.hex}}', bg = 'NONE' })
set_hl(0, 'IblIndent',             { fg = '{{colors.surface_container_highest.default.hex}}', bg = 'NONE' })
set_hl(0, 'IblScope',              { fg = '{{colors.outline_variant.default.hex}}', bg = 'NONE' })
set_hl(0, 'IblWhitespace',         { fg = '{{colors.surface_container_highest.default.hex}}', bg = 'NONE' })
set_hl(0, 'MiniIndentscopeSymbol', { fg = '{{colors.outline_variant.default.hex}}', bg = 'NONE' })
set_hl(0, 'MiniIndentscopePrefix', { fg = '{{colors.surface_container_highest.default.hex}}', bg = 'NONE' })

-- ==========================================================================
-- 3. SYNTAX CONTRAST & TREESITTER FIXES
-- ==========================================================================
local function set_hl_multiple(groups, value)
    for _, g in ipairs(groups) do
        set_hl(0, g, value)
    end
end

-- Comments (readable, slightly italic)
set_hl_multiple({ 'Comment', 'TSComment', '@comment', '@comment.documentation' }, {
    fg = '{{colors.outline.default.hex}}',
    italic = true,
})

-- Keywords & Flow Control (vivid, prominent bold)
set_hl_multiple({
    'Keyword', 'TSKeyword', 'TSKeywordFunction', 'TSRepeat', 'TSConditional',
    '@keyword', '@keyword.function', '@keyword.return', '@keyword.operator',
    '@keyword.conditional', '@keyword.repeat', '@keyword.import', 'Statement',
}, {
    fg = '{{colors.primary.default.hex}}',
    bold = true,
})

-- Functions & Methods (clean and bright)
set_hl_multiple({
    'Function', 'TSFunction', 'TSMethod', 'Method',
    '@function', '@function.call', '@function.method', '@function.method.call', '@function.builtin',
}, {
    fg = '{{colors.tertiary.default.hex}}',
})

-- Types, Classes & Structures
set_hl_multiple({
    'Type', 'TSType', 'TSTypeBuiltin', 'Structure', 'Typedef',
    '@type', '@type.builtin', '@type.definition',
}, {
    fg = '{{colors.primary_fixed.default.hex}}',
    bold = true,
})

-- Strings
set_hl_multiple({
    'String', 'TSString', '@string', '@string.escape', '@string.regexp',
}, {
    fg = '{{colors.secondary_fixed.default.hex}}',
})

-- Constants & Numbers
set_hl_multiple({
    'Constant', 'Number', 'Boolean', 'Float',
    'TSConstant', 'TSNumber', 'TSBoolean', 'TSFloat',
    '@constant', '@constant.builtin', '@number', '@boolean',
}, {
    fg = '{{colors.tertiary_fixed.default.hex}}',
})

-- Variables
set_hl_multiple({ 'Identifier', 'TSVariable', '@variable' }, {
    fg = '{{colors.on_surface.default.hex}}',
})
set_hl_multiple({ 'TSVariableBuiltin', '@variable.builtin' }, {
    fg = '{{colors.error.default.hex}}',
    italic = true,
})
set_hl_multiple({ '@variable.parameter' }, {
    fg = '{{colors.tertiary.default.hex}}',
    italic = true,
})

-- Operators & Punctuation
set_hl_multiple({ 'Operator', 'TSOperator', '@operator' }, {
    fg = '{{colors.on_surface_variant.default.hex}}',
})
set_hl_multiple({ 'Delimiter', 'TSPunctDelimiter', 'TSPunctBracket', '@punctuation.delimiter', '@punctuation.bracket' }, {
    fg = '{{colors.outline.default.hex}}',
})

-- Diagnostics (LSP / Ruff / Linters)
set_hl(0, 'DiagnosticError', { fg = '{{colors.error.default.hex}}' })
set_hl(0, 'DiagnosticWarn',  { fg = '{{colors.tertiary_fixed.default.hex}}' })
set_hl(0, 'DiagnosticInfo',  { fg = '{{colors.secondary.default.hex}}' })
set_hl(0, 'DiagnosticHint',  { fg = '{{colors.tertiary.default.hex}}' })
set_hl(0, 'DiagnosticUnderlineError', { undercurl = true, sp = '{{colors.error.default.hex}}' })
set_hl(0, 'DiagnosticUnderlineWarn',  { undercurl = true, sp = '{{colors.tertiary_fixed.default.hex}}' })
set_hl(0, 'DiagnosticUnderlineInfo',  { undercurl = true, sp = '{{colors.secondary.default.hex}}' })
set_hl(0, 'DiagnosticUnderlineHint',  { undercurl = true, sp = '{{colors.tertiary.default.hex}}' })
