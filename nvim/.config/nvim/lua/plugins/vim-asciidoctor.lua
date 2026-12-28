return {{
    "habamax/vim-asciidoctor",
    init = function()
        vim.g.asciidoctor_executable = "asciidoctor"
        vim.g.asciidoctor_pdf_executable = "asciidoctor-pdf"
        vim.g.asciidoctor_fenced_languages = { "python", "c", "cs" }
    end,
    config = function()
        vim.api.nvim_create_autocmd("BufEnter", {
            pattern = { "*.ad", "*.adoc", "*.asciidoc" },
            callback = function()
                vim.cmd("compiler asciidoctor2pdf")
            end,
        })
    end
}};
