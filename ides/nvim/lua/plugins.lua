vim.pack.add({ { src = 'https://github.com/nvim-lua/plenary.nvim'} })

local config_path = vim.fn.stdpath('config')
local plugins_dir = config_path .. '/lua/plugins'

local uv = vim.uv or vim.loop
local handle = uv.fs_scandir(plugins_dir)

if handle then
	while true do
		local name, t = uv.fs_scandir_next(handle)
		if not name then break end

		if t == 'file' and name:match('%.lua$') then
			local mod_name = ('plugins.%s'):format(name:gsub('%.lua$', ''))

			local ok, err = pcall(require, mod_name)
			if not ok then
				vim.schedule(function()
					print(('Error loading %s: %s'):format(mod_name, tostring(err)))
				end)
			end
		end
	end
end
