vim.loader.enable()

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("fletcher.config.options")
require("fletcher.config.workspace")
require("fletcher.plugins")
require("fletcher.config.keymaps")
