return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons",
        "MunifTanjim/nui.nvim"
    },
    config = function()
        require("neo-tree").setup({
            filesystem = {
                follow_current_file = {
                    enabled = true,
                    leave_dirs_open = false,
                },
                use_libuv_file_watcher = true,
                window = {
                    mappings = {
                                ["<2-LeftMouse>"] = "open",           -- double left click to open
                                ["<2-RightMouse>"] = "open",          -- double right click to open
                                ["<C-RightMouse>"] = "add_directory", -- Ctrl + RightClick to add folder
                                ["<C-S-RightMouse>"] = "add",         -- Ctrl + Shift + RightClick to add file
                                ["<C-S-D>"] = "delete",      -- Ctrl + D + RightClick to delete
                    }
                }
            },
            buffers = {
                window = {
                    mappings = {
                        ["<2-LeftMouse>"] = "open",
                    }
                }
            }
        })

        -- Optional keymaps
        vim.keymap.set("n", "<leader>l", ":Neotree toggle<CR>", { desc = "Toggle Neo-tree filesystem" })
        vim.keymap.set("n", "<leader>bf", ":Neotree buffers reveal float<CR>", {})
    end
}

