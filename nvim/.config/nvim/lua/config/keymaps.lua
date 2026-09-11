-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local map = vim.keymap.set

-- ==========================================================================
-- 1. Fuzzy File & Buffer Switcher (fzf-lua / LazyVim Picker)
-- ==========================================================================

-- Standard quick fuzzy file finder (<C-p> & <leader><space>)
map("n", "<C-p>", LazyVim.pick("files"), { desc = "Fuzzy Find Files" })
map("n", "<leader><space>", LazyVim.pick("files"), { desc = "Find Files (Root Dir)" })
map("n", "<leader>ff", LazyVim.pick("files"), { desc = "Find Files (Root Dir)" })
map("n", "<leader>fF", LazyVim.pick("files", { root = false }), { desc = "Find Files (cwd)" })
map("n", "<leader>fr", LazyVim.pick("oldfiles"), { desc = "Recent Files" })

-- Buffer Switcher
map("n", "<leader>,", LazyVim.pick("buffers"), { desc = "Switch Buffer" })
map("n", "<leader>fb", LazyVim.pick("buffers"), { desc = "Buffers" })

-- Fast filters with Alt keys
map("n", "<M-i>", LazyVim.pick("git_files"), { desc = "Find Git Files" })
map("n", "<M-h>", function()
    require("fzf-lua").files({ hidden = true, no_ignore = true })
end, { desc = "Find All Files (incl. hidden/ignored)" })

-- Project-wide search (Live Grep)
map("n", "<leader>sr", LazyVim.pick("live_grep"), { desc = "Search Project (Grep)" })
map("n", "<leader>sg", LazyVim.pick("live_grep"), { desc = "Grep Project" })
map("n", "<leader>sw", LazyVim.pick("grep_cword"), { desc = "Search Word Under Cursor" })
map("n", "<leader>/", LazyVim.pick("live_grep"), { desc = "Grep (Root Dir)" })

-- ==========================================================================
-- 2. Terminal, Explorer & Lazygit Integrations
-- ==========================================================================

-- Toggle floating terminal with Alt + Enter
map("n", "<M-CR>", function() Snacks.terminal() end, { desc = "Toggle Terminal" })
map("t", "<M-CR>", "<cmd>close<cr>", { desc = "Hide Terminal" })

-- Toggle Neotree (File Explorer) with <leader>e
map("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Toggle Explorer" })

-- Lazygit
map("n", "<leader>gg", function() Snacks.lazygit({ cwd = LazyVim.root.git() }) end, { desc = "Lazygit (Root Dir)" })
map("n", "<leader>gG", function() Snacks.lazygit() end, { desc = "Lazygit (cwd)" })
map("n", "<leader>gf", function() Snacks.lazygit.log_file() end, { desc = "Lazygit Current File History" })
map("n", "<leader>gl", function() Snacks.lazygit.log({ cwd = LazyVim.root.git() }) end, { desc = "Lazygit Log (Root Dir)" })
map("n", "<leader>gL", function() Snacks.lazygit.log() end, { desc = "Lazygit Log (cwd)" })

-- ==========================================================================
-- 3. Code Navigation, Diagnostics & LSP
-- ==========================================================================

-- Fast line diagnostics floating window
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })

-- Quickfix list navigation
map("n", "[q", vim.cmd.cprev, { desc = "Previous Quickfix" })
map("n", "]q", vim.cmd.cnext, { desc = "Next Quickfix" })

-- ==========================================================================
-- 4. Editor Ergonomics & Polish
-- ==========================================================================

-- Better visual indenting (stay in visual mode after indenting)
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Move lines up/down in visual mode
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move Selection Down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move Selection Up" })

-- Clear search highlight with <Esc>
map({ "i", "n" }, "<esc>", "<cmd>noh<cr><esc>", { desc = "Escape and Clear hlsearch" })
