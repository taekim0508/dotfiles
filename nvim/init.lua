-- Match WezTerm rose-pine-moon theme
vim.cmd("set termguicolors")
vim.cmd("colorscheme rose-pine-moon")

-- Basic editor settings
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.cursorline = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2

-- Make Neovim background blend better with transparent WezTerm
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
vim.api.nvim_set_hl(0, "LineNr", { fg = "#6e6a86", bg = "none" })
vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#c4a7e7", bg = "none", bold = true })
