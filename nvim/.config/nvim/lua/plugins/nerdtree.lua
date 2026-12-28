return {
    "preservim/nerdtree",
    lazy = false,
    dependencies = { "ryanoasis/vim-devicons" },
    keys = {
        { "<leader>n", "<cmd>NERDTreeFocus<cr>", desc = "NERDTree" },
    },
    -- Start NERDTree if vim is started without file arguments
    init = function()
        vim.g.nerdtree_stdin = false
        vim.api.nvim_create_autocmd("StdinReadPre", {
            group = vim.api.nvim_create_augroup("NerdtreeStartup", { clear = true }),
            pattern = "*",
            callback = function()
                vim.g.nerdtree_stdin = true
            end,
        })
        vim.api.nvim_create_autocmd("VimEnter", {
            group = "NerdtreeStartup",
            once = true,
            callback = function()
                if vim.fn.argc() == 0 and not vim.g.nerdtree_stdin then
                    vim.cmd("NERDTree")
                end
            end,
        })
    end,

    -- Exit vim if NERDTree is the only window in the only tab,
    -- and close a tab if it is the only window in that tab.
    config = function()
        local group = vim.api.nvim_create_augroup("NerdtreeAutoQuit", { clear = true })

        vim.api.nvim_create_autocmd("BufEnter", {
            group = group,
            callback = function()
                local tree = vim.b.NERDTree
                if not tree or vim.fn.winnr("$") ~= 1 then
                    return
                end
                local only_tab = vim.fn.tabpagenr("$") == 1
                if only_tab or tree.isTabTree(tree) then
                    vim.schedule(function()
                        pcall(vim.cmd, "confirm quit")
                    end)
                end
            end,
        })
    end,
}
