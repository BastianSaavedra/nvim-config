local map = vim.keymap.set

vim.g.mapleader = " "
vim.g.maplocalleader = " "

map("i", "jk", "<Esc>", { desc = "Exit insert mode" })
map("n", "<leader>w", ":w<CR>", { desc = "Save current file" })
map("n", "<leader>q", ":q<CR>", { desc = "Exit nvim" })

-- Navegación de ventanas
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- Resize de splits
map("n", "<C-Up>",    ":resize +2<CR>",          { silent = true })
map("n", "<C-Down>",  ":resize -2<CR>",           { silent = true })
map("n", "<C-Left>",  ":vertical resize -2<CR>",  { silent = true })
map("n", "<C-Right>", ":vertical resize +2<CR>",  { silent = true })

-- Buffers
map("n", "<S-l>", ":bnext<CR>",     { silent = true })
map("n", "<S-h>", ":bprevious<CR>", { silent = true })
map("n", "<leader>bd", ":bdelete<CR>", { desc = "Buffer: cerrar" })

-- Mover líneas en visual
map("v", "J", ":m '>+1<CR>gv=gv", { silent = true })
map("v", "K", ":m '<-2<CR>gv=gv", { silent = true })

-- Mantener cursor centrado
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n",     "nzzzv")
map("n", "N",     "Nzzzv")

-- Pegar sin perder el registro
map("x", "<leader>p", '"_dP', { desc = "Pegar sin perder clipboard" })

-- nvim-tree
-- map("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Explorer" })
-- Reemplaza la línea de nvim-tree por estas:
map("n", "<leader>e",  ":Neotree toggle<CR>",                    { desc = "Explorer: toggle" })
map("n", "<leader>ef", ":Neotree focus<CR>",                     { desc = "Explorer: focus" })
map("n", "<leader>eg", ":Neotree float git_status<CR>",          { desc = "Explorer: git status" })
map("n", "<leader>eb", ":Neotree buffers reveal float<CR>",      { desc = "Explorer: buffers" })
-- Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>",  { desc = "Buscar archivos" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>",   { desc = "Buscar en proyecto" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>",     { desc = "Buffers abiertos" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>",   { desc = "Help tags" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>",    { desc = "Archivos recientes" })

-- LSP (se sobreescriben por buffer en lsp.lua, esto es fallback)
map("n", "<leader>lq", ":Trouble diagnostics toggle<CR>", { desc = "Diagnosticos" })

-- Formatear
map("n", "<leader>cf", function() require("conform").format({ async = true }) end, { desc = "Formatear archivo" })

-- Limpiar highlights
map("n", "<Esc>", ":noh<CR>", { silent = true })

-- Guardar rápido
map({ "n", "i" }, "<C-s>", "<Esc>:w<CR>", { silent = true })

-- Themery
map("n", "<leader>ut", "<cmd>Themery<CR>", { desc = "Theme: Select"})
