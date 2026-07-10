local opt = vim.opt

-- UI
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.colorcolumn = "88"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.termguicolors = true
opt.showmode = false         -- lualine lo maneja
opt.cmdheight = 1
opt.pumheight = 10

-- Tabs / indentación
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true
opt.breakindent = true

-- Búsqueda
opt.hlsearch = false
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true

-- Archivos
opt.swapfile = false
opt.backup = false
opt.undofile = true
opt.undodir = vim.fn.stdpath("data") .. "/undo"

-- Splits
opt.splitright = true
opt.splitbelow = true

-- Miscelánea
opt.wrap = false
opt.updatetime = 250
opt.timeoutlen = 300
opt.completeopt = { "menuone", "noselect" }
opt.fileencoding = "utf-8"
opt.clipboard = "unnamedplus"
opt.mouse = "a"
