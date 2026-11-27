vim.api.nvim_create_autocmd('FileType', {
    pattern = {'json', 'jsonc'},
    callback = function(event)
        -- Guard: skip if already running
        local clients = vim.lsp.get_clients({ name = 'jsonls' })
        if #clients > 0 then
            return
        end

        local cmd = vim.fn.executable('vscode-json-language-server') == 1 and {'vscode-json-language-server', '--stdio'} or nil
        if not cmd then
            return
        end

        vim.lsp.config('jsonls', {
            cmd = cmd,
            settings = {
                json = {
                    schemas = {
                        {
                            fileMatch = { 'package.json' },
                            url = 'https://json.schemastore.org/package.json'
                        },
                    },
                },
            },
            root_dir = vim.fs.root(0, {'.git', 'package.json'}),
        })

        vim.lsp.enable({ 'jsonls' })
    end,
})
