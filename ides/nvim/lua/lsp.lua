vim.pack.add({ { src = 'https://github.com/neovim/nvim-lspconfig'} })

local config_path = vim.fn.stdpath('config')
local lsp_dir = config_path .. '/lua/lsp'

local uv = vim.uv or vim.loop
local handle = uv.fs_scandir(lsp_dir)

if handle then
	while true do
		local name, t = uv.fs_scandir_next(handle)
		if not name then break end

		if t == 'file' and name:match('%.lua$') and name ~= '__init__.lua' then
			local file_basename = name:gsub('%.lua$', '')
			local mod_name = ('lsp.%s'):format(file_basename)

			local ok, err = pcall(require, mod_name)
			if not ok then
				vim.schedule(function()
					print(('Error loading %s: %s'):format(mod_name, tostring(err)))
				end)
			end
		end
	end
end

-- only globally loaded servers; always runs
vim.lsp.enable({'lua_ls'})

vim.diagnostic.config({
	virtual_lines = true,
	signs = false
})

vim.lsp.inlay_hint.enable(true)

vim.keymap.set("n", "grd", "<cmd>lua vim.lsp.buf.definition()<CR>")
vim.keymap.set("n", "grD", "<cmd>lua vim.lsp.buf.global_definition()<CR>")
