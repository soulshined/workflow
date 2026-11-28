vim.pack.add({ { src = 'https://github.com/neovim/nvim-lspconfig'} })

require('lsp-capabilities')

local profiles = {
	shared = {
		'lua_ls',
		'jsonls',
		'yamlls'
	},
	hostname = {
		archbtw = { 'csharp_ls' },
	},
}

local hostname = vim.uv.os_gethostname()
local matched_ls = {}

for _,name in ipairs(profiles.shared) do
	matched_ls[name] = true
end

local matched_hostname_ls = hostname and profiles.hostname[hostname]
if matched_hostname_ls then
	for _,name in ipairs(matched_hostname_ls) do
		matched_ls[name] = true
	end
end


local config_path = vim.fn.stdpath('config')
local lsp_dir = config_path .. '/lua/lsp'

local uv = vim.uv or vim.loop
local handle = uv.fs_scandir(lsp_dir)

if handle then
	while true do
		local name, t = uv.fs_scandir_next(handle)
		if not name then break end
		t = t or (uv.fs_stat(lsp_dir .. '/' .. name) or {}).type

		if t == 'file' and name:match('%.lua$') and name ~= '__init__.lua' then
			local file_basename = name:gsub('%.lua$', '')
			local mod_name = ('lsp.%s'):format(file_basename)

			if matched_ls[file_basename] then
				local ok, err = pcall(require, mod_name)
				if not ok then
					vim.schedule(function()
						print(('Error loading %s: %s'):format(mod_name, tostring(err)))
					end)
				end
			end
		end
	end
end

vim.diagnostic.config({
	virtual_lines = true,
	signs = false
})

vim.lsp.inlay_hint.enable(true)

vim.keymap.set("n", "grd", "<cmd>lua vim.lsp.buf.definition()<CR>")
