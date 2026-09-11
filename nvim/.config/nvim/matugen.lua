-- ==========================================================================
-- 1. BASE16 PALETTE INITIALIZATION (Material You / Matugen)
-- ==========================================================================
-- Generated automatically by matugen.
-- Base16 mapping using high-contrast, vibrant Material You tokens.
require('base16-colorscheme').setup({
    base00 = "#11140f",                 -- Default Background (stripped for transparency)
    base01 = "#1d211b",           -- Lighter Background (status bars, line highlights)
    base02 = "#32362f",   -- Selection Background
    base03 = "#8d9387",                     -- Comments, Line Numbers (readable warm tone)
    base04 = "#c3c8bc",          -- Secondary foreground / Status line text
    base05 = "#e1e4da",                  -- Default Foreground (bright, crisp, readable)
    base06 = "#e1e4da",                  -- Light Foreground
    base07 = "#363a34",              -- Bright Background / Text

    -- Syntax accents (Tone 80/90 high-contrast colors, never dark container colors)
    base08 = "#ffb4ab",                       -- Variables / Tags / Errors / Diff Deleted (Coral Red)
    base09 = "#bcebef",              -- Constants / Numbers / Booleans (Ice Cyan)
    base0A = "#c0efb0",               -- Classes / Types / Structure (Bright Mint Gold)
    base0B = "#d7e8cd",             -- Strings / Diff Inserted (Soft Sage)
    base0C = "#a0cfd2",                    -- Regex / Escape / Delimiters / Operators (Cyan Aqua)
    base0D = "#a4d396",                     -- Functions / Methods (Vivid Primary)
    base0E = "#bbcbb2",                   -- Keywords / Storage / Control Flow (Crisp Secondary)
    base0F = "#a0cfd2",          -- Special / Delimiters / Special Char
})

vim.g.colors_name = "matugen"

-- ==========================================================================
-- 2. TRANSPARENCY & UI HIGHLIGHTS
-- ==========================================================================
local set_hl = vim.api.nvim_set_hl

-- Main editor transparency
set_hl(0, 'Normal',       { fg = '#e1e4da', bg = 'NONE', ctermbg = 'NONE' })
set_hl(0, 'NormalNC',     { fg = '#e1e4da', bg = 'NONE', ctermbg = 'NONE' })
set_hl(0, 'NormalFloat',  { fg = '#e1e4da', bg = 'NONE', ctermbg = 'NONE' })
set_hl(0, 'FloatBorder',  { fg = '#8d9387', bg = 'NONE', ctermbg = 'NONE' })
set_hl(0, 'FloatTitle',   { fg = '#a4d396', bg = 'NONE', bold = true })
set_hl(0, 'SignColumn',   { fg = '#8d9387', bg = 'NONE', ctermbg = 'NONE' })
set_hl(0, 'FoldColumn',   { fg = '#8d9387', bg = 'NONE', ctermbg = 'NONE' })
set_hl(0, 'LineNr',       { fg = '#8d9387', bg = 'NONE', ctermbg = 'NONE' })
set_hl(0, 'CursorLineNr', { fg = '#a4d396', bg = 'NONE', bold = true })
set_hl(0, 'NonText',      { fg = '#32362f', bg = 'NONE' })
set_hl(0, 'EndOfBuffer',  { fg = '#32362f', bg = 'NONE' })
set_hl(0, 'MsgArea',      { fg = '#e1e4da', bg = 'NONE' })

-- Splits and Windows
set_hl(0, 'VertSplit',    { fg = '#43483f', bg = 'NONE' })
set_hl(0, 'WinSeparator', { fg = '#43483f', bg = 'NONE' })
set_hl(0, 'StatusLine',   { fg = '#e1e4da', bg = 'NONE' })
set_hl(0, 'StatusLineNC', { fg = '#8d9387', bg = 'NONE' })
set_hl(0, 'WinBar',       { fg = '#e1e4da', bg = 'NONE' })
set_hl(0, 'WinBarNC',     { fg = '#8d9387', bg = 'NONE' })

-- Cursor and Selection
set_hl(0, 'CursorLine',   { bg = '#191d17' })
set_hl(0, 'CursorColumn', { bg = '#191d17' })
set_hl(0, 'ColorColumn',  { bg = '#191d17' })
set_hl(0, 'Visual',       { bg = '#32362f', fg = '#e1e4da' })
set_hl(0, 'VisualNOS',    { bg = '#272b25' })

-- Search
set_hl(0, 'Search',       { bg = '#272b25', fg = '#a4d396', bold = true })
set_hl(0, 'IncSearch',    { bg = '#a4d396', fg = '#10380c', bold = true })
set_hl(0, 'CurSearch',    { bg = '#a4d396', fg = '#10380c', bold = true })

-- Completion Popups (Pmenu)
set_hl(0, 'Pmenu',        { fg = '#e1e4da', bg = '#1d211b' })
set_hl(0, 'PmenuSel',     { fg = '#10380c', bg = '#a4d396', bold = true })
set_hl(0, 'PmenuSbar',    { bg = '#32362f' })
set_hl(0, 'PmenuThumb',   { bg = '#8d9387' })
set_hl(0, 'PmenuBorder',  { fg = '#8d9387', bg = '#1d211b' })

-- Trees & File Explorers
set_hl(0, 'NeoTreeNormal',       { fg = '#e1e4da', bg = 'NONE' })
set_hl(0, 'NeoTreeNormalNC',     { fg = '#e1e4da', bg = 'NONE' })
set_hl(0, 'NeoTreeEndOfBuffer',  { fg = '#32362f', bg = 'NONE' })
set_hl(0, 'NeoTreeWinSeparator', { fg = '#43483f', bg = 'NONE' })

-- WhichKey Popups & Command Guide
set_hl(0, 'WhichKey',          { fg = '#a4d396', bold = true })
set_hl(0, 'WhichKeyGroup',     { fg = '#bbcbb2', bold = true })
set_hl(0, 'WhichKeyDesc',      { fg = '#e1e4da' })
set_hl(0, 'WhichKeySeparator', { fg = '#8d9387' })
set_hl(0, 'WhichKeyNormal',    { fg = '#e1e4da', bg = 'NONE' })
set_hl(0, 'WhichKeyBorder',    { fg = '#8d9387', bg = 'NONE' })
set_hl(0, 'WhichKeyTitle',     { fg = '#a4d396', bg = 'NONE', bold = true })

-- Fuzzy Finders (FzfLua / Snacks Picker)
set_hl(0, 'FzfLuaNormal',      { fg = '#e1e4da', bg = 'NONE' })
set_hl(0, 'FzfLuaBorder',      { fg = '#8d9387', bg = 'NONE' })
set_hl(0, 'FzfLuaTitle',       { fg = '#a4d396', bg = 'NONE', bold = true })
set_hl(0, 'FzfLuaCursorLine',  { bg = '#272b25', fg = '#a4d396' })
set_hl(0, 'SnacksPickerNormal', { fg = '#e1e4da', bg = 'NONE' })
set_hl(0, 'SnacksPickerBorder', { fg = '#8d9387', bg = 'NONE' })

-- Git Signs
set_hl(0, 'GitSignsAdd',    { fg = '#a4d396', bg = 'NONE' })
set_hl(0, 'GitSignsChange', { fg = '#bbcbb2', bg = 'NONE' })
set_hl(0, 'GitSignsDelete', { fg = '#ffb4ab', bg = 'NONE' })

-- Indent Guides & Line Guides (Snacks, IBL, mini.indentscope)
set_hl(0, 'SnacksIndent',          { fg = '#32362f', bg = 'NONE' })
set_hl(0, 'SnacksIndentScope',     { fg = '#43483f', bg = 'NONE' })
set_hl(0, 'SnacksIndentChunk',     { fg = '#43483f', bg = 'NONE' })
set_hl(0, 'IblIndent',             { fg = '#32362f', bg = 'NONE' })
set_hl(0, 'IblScope',              { fg = '#43483f', bg = 'NONE' })
set_hl(0, 'IblWhitespace',         { fg = '#32362f', bg = 'NONE' })
set_hl(0, 'MiniIndentscopeSymbol', { fg = '#43483f', bg = 'NONE' })
set_hl(0, 'MiniIndentscopePrefix', { fg = '#32362f', bg = 'NONE' })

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
    fg = '#8d9387',
    italic = true,
})

-- Keywords & Flow Control (vivid, prominent bold)
set_hl_multiple({
    'Keyword', 'TSKeyword', 'TSKeywordFunction', 'TSRepeat', 'TSConditional',
    '@keyword', '@keyword.function', '@keyword.return', '@keyword.operator',
    '@keyword.conditional', '@keyword.repeat', '@keyword.import', 'Statement',
}, {
    fg = '#a4d396',
    bold = true,
})

-- Functions & Methods (clean and bright)
set_hl_multiple({
    'Function', 'TSFunction', 'TSMethod', 'Method',
    '@function', '@function.call', '@function.method', '@function.method.call', '@function.builtin',
}, {
    fg = '#a0cfd2',
})

-- Types, Classes & Structures
set_hl_multiple({
    'Type', 'TSType', 'TSTypeBuiltin', 'Structure', 'Typedef',
    '@type', '@type.builtin', '@type.definition',
}, {
    fg = '#c0efb0',
    bold = true,
})

-- Strings
set_hl_multiple({
    'String', 'TSString', '@string', '@string.escape', '@string.regexp',
}, {
    fg = '#d7e8cd',
})

-- Constants & Numbers
set_hl_multiple({
    'Constant', 'Number', 'Boolean', 'Float',
    'TSConstant', 'TSNumber', 'TSBoolean', 'TSFloat',
    '@constant', '@constant.builtin', '@number', '@boolean',
}, {
    fg = '#bcebef',
})

-- Variables
set_hl_multiple({ 'Identifier', 'TSVariable', '@variable' }, {
    fg = '#e1e4da',
})
set_hl_multiple({ 'TSVariableBuiltin', '@variable.builtin' }, {
    fg = '#ffb4ab',
    italic = true,
})
set_hl_multiple({ '@variable.parameter' }, {
    fg = '#a0cfd2',
    italic = true,
})

-- Operators & Punctuation
set_hl_multiple({ 'Operator', 'TSOperator', '@operator' }, {
    fg = '#c3c8bc',
})
set_hl_multiple({ 'Delimiter', 'TSPunctDelimiter', 'TSPunctBracket', '@punctuation.delimiter', '@punctuation.bracket' }, {
    fg = '#8d9387',
})

-- Diagnostics (LSP / Ruff / Linters)
set_hl(0, 'DiagnosticError', { fg = '#ffb4ab' })
set_hl(0, 'DiagnosticWarn',  { fg = '#bcebef' })
set_hl(0, 'DiagnosticInfo',  { fg = '#bbcbb2' })
set_hl(0, 'DiagnosticHint',  { fg = '#a0cfd2' })
set_hl(0, 'DiagnosticUnderlineError', { undercurl = true, sp = '#ffb4ab' })
set_hl(0, 'DiagnosticUnderlineWarn',  { undercurl = true, sp = '#bcebef' })
set_hl(0, 'DiagnosticUnderlineInfo',  { undercurl = true, sp = '#bbcbb2' })
set_hl(0, 'DiagnosticUnderlineHint',  { undercurl = true, sp = '#a0cfd2' })
