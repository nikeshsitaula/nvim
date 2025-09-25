return {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
        -- Set your preferred flavor: "latte", "frappe", "macchiato", or "mocha"
        vim.g.catppuccin_flavour = "mocha"

        -- customize highlights
        require("catppuccin").setup({
            transparent_background = false,
            term_colors = true,
            styles = {
                comments = {"italic"},
                functions = {"bold"}
            },
            integrations = {
                telescope = true,
                nvimtree = true
                -- add more plugin integrations here
            }
        })

        -- Apply the colorscheme
        vim.cmd.colorscheme "catppuccin"
    end
}
