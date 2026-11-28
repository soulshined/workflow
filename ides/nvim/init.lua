vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.smartindent = true
vim.opt.autoindent = true
vim.opt.scrolloff = 10
vim.opt.signcolumn = 'yes'
vim.opt.wrap = false
vim.opt.colorcolumn = '100'
vim.opt.mouse = 'a'
vim.opt.list = true
vim.opt.listchars = { tab = '→ ', trail = '•', nbsp = '␣', eol = '', precedes = '«', extends = '«' }
-- decrease update time
vim.updatetime = 250
vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'
-- decrease map sequence wait time
vim.opt.timeoutlen = 300
vim.opt.completeopt = 'menu,menuone,preview,popup,noinsert,fuzzy'
vim.opt.winborder = 'double'
vim.opt.exrc = true -- supports project specific configurations

-- root a session at the session file's directory, not the cwd it was saved from
vim.opt.sessionoptions:remove('curdir')
vim.opt.sessionoptions:append('sesdir')

require('configs')
require('plugins')

require('lsp')
