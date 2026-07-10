vim.opt.packpath:append(vim.fn.stdpath("config"))

require("core.options")
require("core.keymaps")
require("core.autocmds")
require("plugins")
