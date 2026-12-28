return {{
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").install({
            "c",
            "c_sharp",
            "razor",
            "cpp",
            "lua",
            "markdown",
            "markdown_inline",
            "query",
            "rust",
            "vim",
            "vimdoc",
            "html",
            "make",
            "cmake",
        })

        function _G.TreesitterIndentexpr()
            return require("nvim-treesitter").indentexpr()
        end

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
            callback = function(ev)
                local buf = ev.buf
                if not vim.treesitter.get_parser(buf) then
                    return
                end

                -- highlight
                vim.treesitter.start(buf)

                -- indent
                vim.bo[buf].indentexpr = "v:lua.TreesitterIndentexpr()"

                -- folds
                vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
                vim.wo.foldmethod = "manual"
            end,
        })
    end,
}}
