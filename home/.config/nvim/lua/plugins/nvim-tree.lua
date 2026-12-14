return {
    "nvim-tree/nvim-tree.lua",

    lazy = false,

    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    keys = {
        {
            "<leader>e",
            "<cmd>NvimTreeToggle<cr>",
            desc = "Toggle file explorer",
        },
        {
            "<leader>f",
            "<cmd>NvimTreeFocus<cr>",
            desc = "Focus file explorer",
        },
    },

    config = function()
        require("nvim-tree").setup({
            view = {
                side = "left",
                width = "25%",
                signcolumn = "no",
            },

            renderer = {
                group_empty = true,
                highlight_git = true,
                indent_markers = {
                    enable = true,
                },
            },

            filters = {
                dotfiles = false,
            },

            hijack_directories = {
                enable = false,
                auto_open = false,
            },

            actions = {
                open_file = {
                    quit_on_open = false,
                },
            },
        })

        -- Automatically open the file explorer
        vim.api.nvim_create_autocmd("VimEnter", {
            callback = function(data)
                if vim.fn.isdirectory(data.file) == 1 then
                    vim.cmd.enew()
                    vim.cmd.bwipeout(data.buf)
                    vim.cmd.cd(data.file)
                elseif vim.bo[data.buf].buftype ~= "" then
                    return
                end

                require("nvim-tree.api").tree.toggle({
                    focus = false,
                    find_file = true,
                })
            end,
        })
    end,
}
