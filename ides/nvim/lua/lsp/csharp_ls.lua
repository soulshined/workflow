vim.api.nvim_create_autocmd('FileType', {
	pattern = { 'cs' },
	callback = function()
		local clients = vim.lsp.get_clients({ name = 'csharp_ls' })
		if #clients > 0 then
			return
		end

		if vim.fn.executable('csharp-ls') ~= 1 then
			return
		end

		-- Resolves the csharp:/metadata/... URIs csharp-ls returns for symbols
		-- that live in referenced DLLs (go-to-definition into game code).
		vim.pack.add({ { src = 'https://github.com/Decodetalkers/csharpls-extended-lsp.nvim' } })
		local ext = require('csharpls_extended')

		vim.lsp.config('csharp_ls', {
			cmd = { 'csharp-ls' },
			root_dir = vim.fs.root(0, { '*.sln', '*.csproj' }),
			handlers = {
				['textDocument/definition'] = ext.handler,
				['textDocument/typeDefinition'] = ext.handler,
			},
		})

		vim.lsp.enable({ 'csharp_ls' })
	end,
})
