require "nvchad.options"

-- add yours here!
local o = vim.o

o.backup = false
o.cmdheight = 1
vim.opt.completeopt = { "menuone", "noselect" }
o.conceallevel = 0
o.fileencoding = "utf-8"
o.hlsearch = true
o.pumheight = 10
o.swapfile = false
o.termguicolors = true
o.writebackup = false
vim.opt.whichwrap = ""
o.colorcolumn = "80"

o.wrap = false
o.showmode = false
o.splitkeep = "screen"

o.clipboard = "unnamedplus"
o.cursorline = false
o.cursorlineopt = "number"

-- Indenting
o.expandtab = true
o.shiftwidth = 4
o.smartindent = true
o.tabstop = 4
o.softtabstop = 4

o.ignorecase = true
o.smartcase = true
o.mouse = "a"

-- Numbers
o.number = true
o.numberwidth = 2
o.ruler = false
o.relativenumber = true

o.signcolumn = "yes"
o.splitbelow = true
o.splitright = true
o.timeoutlen = 1000
o.undofile = true

vim.opt.guicursor = "n-v-sm:block,i-c-ci-ve:block-blinkwait100-blinkon200-blinkoff500"

-- interval for writing swap file to disk, also used by gitsigns
o.updatetime = 300

-- o.cursorlineopt = 'both' -- to enable cursorline!
