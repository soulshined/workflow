local capabilities = vim.lsp.protocol.make_client_capabilities()

capabilities.textDocument.completion.completionItem = vim.tbl_deep_extend(
	'force',
	capabilities.textDocument.completion.completionItem,
	{
		snippetSupport = true,
		resolveSupport = {
			properties = { 'documentation', 'detail', 'additionalTextEdits' },
		},
	}
)

vim.lsp.config('*', {
	capabilities = capabilities,
})
