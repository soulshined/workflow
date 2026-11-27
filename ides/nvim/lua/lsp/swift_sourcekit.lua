vim.api.nvim_create_autocmd('FileType', {
    pattern = 'swift',
    callback = function(event)
        -- Guard: skip if already running
        local clients = vim.lsp.get_clients({ name = 'swift_sourcekit' })
        if #clients > 0 then
            return
        end

        local cmd = vim.fn.executable('sourcekit-lsp') == 1 and {'sourcekit-lsp'} or nil
        if not cmd then
            vim.notify('⚠️ sourcekit-lsp not found', vim.log.levels.WARN)
            return
        end

        vim.lsp.config('swift_sourcekit', {
            cmd = cmd,
            root_dir = vim.fs.root(0, {'.git', 'Package.swift', 'buildServer.json'}),
        })

        vim.lsp.enable({ 'swift_sourcekit' })
    end,
})
