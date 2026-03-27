-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymap

vim.keymap.set("n", "<leader>r", function()
  vim.cmd("w")
  require("snacks.terminal").open("python3 " .. vim.fn.expand("%") .. "; read", { direction = "horizontal" })
end)

-- =========================
-- VSCode-like TEXT EDITING
-- =========================

local map = vim.keymap.set

-- SELECT ALL
map("n", "<C-a>", "ggVG")

-- COPY / CUT / PASTE (pakai clipboard sistem)
map("v", "<C-c>", '"+y')
map("n", "<C-c>", '"+yy')

map("v", "<C-x>", '"+d')
map("n", "<C-x>", '"+dd')

map("n", "<C-v>", '"+p')
map("i", "<C-v>", '<Esc>"+pa')

-- UNDO / REDO
map("n", "<C-z>", "u")
map("i", "<C-z>", "<Esc>u i")

map("n", "<C-y>", "<C-r>")
map("i", "<C-y>", "<Esc><C-r>i")

-- MOVE LINE UP / DOWN (Alt + j / k)
map("n", "<A-j>", ":m .+1<CR>==")
map("n", "<A-k>", ":m .-2<CR>==")

map("i", "<A-j>", "<Esc>:m .+1<CR>==gi")
map("i", "<A-k>", "<Esc>:m .-2<CR>==gi")

map("v", "<A-j>", ":m '>+1<CR>gv=gv")
map("v", "<A-k>", ":m '<-2<CR>gv=gv")

-- DUPLICATE LINE (Shift + Alt + ↓ / ↑)
map("n", "<A-S-Down>", "yyp")
map("n", "<A-S-Up>", "yyP")

map("i", "<A-S-Down>", "<Esc>yypi")
map("i", "<A-S-Up>", "<Esc>yyPi")

-- DELETE LINE (Ctrl + Shift + K)
map("n", "<C-S-k>", "dd")
map("i", "<C-S-k>", "<Esc>ddi")

-- SELECT WORD
map("n", "<C-d>", "viw")

-- MULTI CURSOR (basic, pakai search next)
map("n", "<C-d>", "*N")
-- tekan Ctrl+d berulang untuk lompat ke kata berikutnya

-- INDENT (tab seperti VSCode)
map("v", "<Tab>", ">gv")
map("v", "<S-Tab>", "<gv")

-- COMMENT TOGGLE (butuh plugin comment)
map("n", "<C-/>", "gcc")
map("v", "<C-/>", "gc")

-- FIND
map("n", "<C-f>", "/")
map("i", "<C-f>", "<Esc>/")

-- GO TO LINE
map("n", "<C-g>", ":")

map("n", "<C-Tab>", ":bnext<CR>", { desc = "Next Buffer" })
map("n", "<S-Tab>", ":bprevious<CR>", { desc = "Previous Buffer" })
