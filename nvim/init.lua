local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.expandtab = true
opt.shiftwidth = 2
opt.ignorecase = true
opt.smartcase = true
opt.signcolumn = "yes"
opt.list = true
opt.listchars = { tab = ">-", trail = "$", extends = ">", precedes = "<" }

vim.cmd.colorscheme("tokyonight")
