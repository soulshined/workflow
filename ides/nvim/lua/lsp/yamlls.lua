vim.api.nvim_create_autocmd('FileType', {
    pattern = 'yaml',
    callback = function()
        local cmd = vim.fn.executable('yaml-language-server') == 1 and {'yaml-language-server', '--stdio'} or nil
        if not cmd then
            return
        end

        vim.lsp.config('yamlls', {
            cmd = cmd,
            settings = {
                yaml = {
                    schemas = {
                        ['kubernetes'] = 'k8s/**/*.yaml',
                        ['https://json.schemastore.org/github-workflow'] = '.github/workflows/*',
                    },
                },
            },
        })

        vim.lsp.enable({ 'yamlls' })
    end,
})
