vim.pack.add({ { src = 'https://github.com/kdheepak/lazygit.nvim' } })

vim.g.lazygit_floating_window_scaling_factor = 1.0

vim.keymap.set('n', '<Leader>gk', '<cmd>LazyGit<CR>', { desc = 'Open LazyGit' } )
