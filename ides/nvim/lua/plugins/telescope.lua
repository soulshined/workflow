vim.pack.add({ { src = 'https://github.com/nvim-telescope/telescope.nvim' } })

require('telescope').setup {
	defaults = {
		file_ignore_patterns = {
			'node_modules/',
		}
	},
	pickers = {
		find_files = {
			follow = true,
			mappings = {
				i = {
					['<C-CR>'] = 'select_vertical',
				},
				n = {
					['<C-CR>'] = 'select_vertical',
				},
			}
		}
	},
}

vim.keymap.set('n', '<Leader>ff', '<cmd>Telescope find_files<CR>', { desc = 'Fuzzy find files in cwd' })
vim.keymap.set('n', '<Leader>fp', '<cmd>Telescope live_grep<CR>', { desc = 'Live grep' })
