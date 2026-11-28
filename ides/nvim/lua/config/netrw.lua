vim.g.netrw_preview = 1
vim.g.netrw_alto = 0
vim.g.netrw_browse_split = 0
vim.g.netrw_liststyle = 3
vim.g.netrw_banner = 0
vim.g.netrw_altfile = 1
vim.g.netrw_winsize = 25

local function focus_netrw_in_tab(tabnr)
	tabnr = tabnr or vim.api.nvim_get_current_tabpage()
	for _, win_id in ipairs(vim.api.nvim_tabpage_list_wins(tabnr)) do
		local bufnr = vim.api.nvim_win_get_buf(win_id)
		if vim.bo[bufnr].filetype == "netrw" then
			vim.api.nvim_set_current_win(win_id)
			return true
		end
	end
	return false
end


vim.keymap.set('n', '<C-S-e>', function()
	if not focus_netrw_in_tab() then
		vim.cmd([[Lexplore]])
	end

	-- if search on explorer should be on-appear
	-- vim.cmd([[call feedkeys('/')]])
end, { desc = 'Open netrw explorer' })

