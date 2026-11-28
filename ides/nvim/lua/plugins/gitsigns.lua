vim.pack.add({{ src = 'https://github.com/lewis6991/gitsigns.nvim' }})

require('gitsigns').setup {
	signs_staged_enable = true,
	signcolumn = true,
	attach_to_untracked = false,
	watch_gitdir = {
		follow_files = true
	},
	current_line_blame = false,
	on_attach = function(buffer)
		local gitsigns = require('gitsigns')

		local function map(mode, l, r, opts)
		  opts = opts or {}
		  opts.buffer = buffer
		  vim.keymap.set(mode, l, r, opts)
		end

		-- Navigation
		map('n', '<Leader>ghn', function()
		  if vim.wo.diff then
			vim.cmd.normal({'<Leader>ghn', bang = true})
		  else
			gitsigns.nav_hunk('next')
		  end
		end)

		map('n', '<Leader>ghN', function()
		  if vim.wo.diff then
			vim.cmd.normal({'<Leader>ghN', bang = true})
		  else
			gitsigns.nav_hunk('prev')
		  end
		end)

		map('n', '<Leader>ghs', gitsigns.stage_hunk)
		map('n', '<Leader>ghr', gitsigns.reset_hunk)

		map('v', '<Leader>ghs', function()
		  gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
		end)

		map('v', '<Leader>ghr', function()
		  gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
		end)

		map('n', '<Leader>ghp', gitsigns.preview_hunk)
		map('n', '<Leader>ghd', gitsigns.preview_hunk_inline)

		map('n', '<Leader>gb', function()
		  gitsigns.blame_line({ full = true })
		end)

		map('n', '<Leader>gd', gitsigns.diffthis)

		map('n', '<Leader>gD', function()
		  gitsigns.diffthis('~')
		end)
	end
}

vim.api.nvim_set_hl(0, 'GitSignsAdd', { fg = '#98c379' })
vim.api.nvim_set_hl(0, 'GitSignsChange', { fg = '#e5c07b' })
vim.api.nvim_set_hl(0, 'GitSignsDelete', { fg = '#e06c75' })
vim.api.nvim_set_hl(0, 'GitSignsUntracked', { fg = '#61afef' })
