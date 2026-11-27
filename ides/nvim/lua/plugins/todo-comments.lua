vim.pack.add({ { src = 'https://github.com/folke/todo-comments.nvim'} })

require('todo-comments').setup {
	signs = false,
	highlight = {
		multiline = true,
		keyword = 'bg',
	},
	search = {
		command = 'rg',
		args = {
			'--color=never',
			'--no-heading',
			'--with-filename',
			'--line-number',
			'--column',
		},
		-- don't replace (KEYWORDS)
		pattern = [[\b(KEYWORDS):]],
	},
}
