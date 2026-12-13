-- Lsp configs

vim.lsp.enable("roslyn_ls")

vim.lsp.config("roslyn_ls", {
    filetypes = { "razor", "cs" },

    settings = {
        ["csharp|background_analysis"] = {
            dotnet_analyser_diagnostics_scope = "openFiles",
            dotnet_compiler_diagnostics_scope = "openFiles",
        },
    },
})

vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(ev)
        --vim.keymap
    end,
})

-- Apparently not working, should show inferred type hints
vim.keymap.set( "n", "<leader>lh", function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled()) end,
        { desc = "Hints toggle", buf = bufnr })

vim.diagnostic.config({
    virtual_lines = {
        current_line = true
    }
})
