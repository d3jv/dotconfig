return {
    "neovim/nvim-lspconfig",
    config = function()
        vim.lsp.enable({
            "clangd",
            "csharp_ls"
        })
    end,
}
