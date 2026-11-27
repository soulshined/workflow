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

vim.keymap.set('n', '<Leader>ff', function()
	local includes = vim.g.telescope_hidden_include
	if not includes then
		require('telescope.builtin').find_files()
		return
	end

	local allowed = {}
	for _, name in ipairs(includes) do
		allowed[name] = true
	end

	-- Use rg --hidden, then exclude each hidden entry that isn't in the allow list
	local cmd = { 'rg', '--files', '--hidden', '--follow', '--no-require-git' }
	local cwd = vim.fn.getcwd()
	for name in vim.fs.dir(cwd) do
		if name:sub(1, 1) == '.' and not allowed[name] then
			table.insert(cmd, '--glob')
			table.insert(cmd, '!' .. name)
		end
	end

	require('telescope.builtin').find_files({ find_command = cmd })
end, { desc = 'Fuzzy find files in cwd' })

vim.keymap.set('n', '<Leader>fp', '<cmd>Telescope live_grep<CR>', { desc = 'Live grep' })
