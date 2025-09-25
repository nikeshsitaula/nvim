return {
    "tjdevries/php.nvim",
    dependencies = {"nvim-treesitter/nvim-treesitter", "neovim/nvim-lspconfig"},
    config = function()
        require("php").setup()
    end
}

