vim.g.mapleader = '\\'
vim.cmd("syntax on")

local o = vim.opt
o.tabstop = 4
o.softtabstop = 4
o.shiftwidth = 4
o.number = true
o.ignorecase = true
o.smartcase = true
o.updatetime = 300
o.cindent = true
o.autoindent = true
o.colorcolumn = "81"
o.signcolumn = "number"
o.showbreak = "+++"
o.mouse = ""

---------- KEYMAPS ----------
local set = vim.keymap.set
local opts = { noremap = true }

-- move lines (ctrl+up/down) in normal/insert/visual
set("n", "<C-Up>", ":m-2<CR>", opts)
set("n", "<C-Down>", ":m+<CR>", opts)
set("i", "<C-Up>", "<Esc>:m-2<CR>", opts)
set("i", "<C-Down>", "<Esc>:m+<CR>", opts)
set("v", "<C-Up>", ":m '<-2<CR>gv=gv", opts)
set("v", "<C-Down>", ":m '>+1<CR>gv=gv", opts)

-- tab management
set("n", "<leader>tn", ":tabnew<cr>", opts)
set("n", "<leader>tm", ":tabmove", opts)
set("n", "<leader>tc", ":tabclose<cr>", opts)
set("n", "<leader>to", ":tabonly<cr>", opts)

-- lsp actions
set("n", "gD", "<cmd>lua vim.lsp.buf.declaration()<CR>", opts)
set("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", opts)
set("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<CR>", opts)
set("n", "gr", "<cmd>lua vim.lsp.buf.references()<CR>", opts)
set("n", "gl", "<cmd>lua vim.diagnostic.open_float()<cr>", opts)
set("n", "<leader>a", "<cmd>lua vim.lsp.buf.code_action()<cr>", opts)

-- format selection
set({ "n", "v" }, "<leader>f", function()
    vim.lsp.buf.format({ async = false })
end)

---------- FILETYPE ----------
vim.filetype.add({
    extension = {
        ad = "asciidoctor",
        arb = "json",
        razor = "razor",
        cshtml = "razor",
    },
})

---------- LOOK ----------
vim.lsp.semantic_tokens.enable(false)

local icons = {
    [vim.diagnostic.severity.ERROR] = "",
    [vim.diagnostic.severity.WARN] = "",
    [vim.diagnostic.severity.INFO] = "",
    [vim.diagnostic.severity.HINT] = "",
}

vim.diagnostic.config({
    signs = {
        text = icons,
    },
    virtual_text = {
        current_line = true,
        prefix = function(diagnostic)
            return icons[diagnostic.severity] or "•"
        end,
    },
    float = { source = true },
})

require("lazy-bootstrap")
