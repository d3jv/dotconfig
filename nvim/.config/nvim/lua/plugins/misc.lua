return {
    { "aklt/plantuml-syntax" },
    { "ap/vim-css-color" },
    { "dart-lang/dart-vim-plugin" },
    { "lervag/vimtex" },
    { "rust-lang/rust.vim" },
    { "tpope/vim-commentary" },
    { "tpope/vim-fugitive" },
    { "tpope/vim-repeat" },
    { "tpope/vim-sleuth" },
    { "tpope/vim-surround" },
    { "junegunn/fzf.vim" },
    { "Decodetalkers/csharpls-extended-lsp.nvim" },

    { "ryanoasis/vim-devicons", lazy = false },
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate",
    }
};
