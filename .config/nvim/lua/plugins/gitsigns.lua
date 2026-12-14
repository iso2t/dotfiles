return {
    "lewis6991/gitsigns.nvim",

    keys = {
        {
            "<leader>gb",
            "<cmd>Gitsigns toggle_current_line_blame<cr>",
            desc = "Toggle Git blame",
        },
        {
            "<leader>gp",
            "<cmd>Gitsigns preview_hunk<cr>",
            desc = "Preview change",
        },
        {
            "<leader>gs",
            "<cmd>Gitsigns stage_hunk<cr>",
            desc = "Stage change",
        },
    },

    opts = {
        current_line_blame = false,

        current_line_blame_opts = {
            delay = 300,
        },

        signs = {
            add = { text = "│" },
            change = { text = "│" },
            delete = { text = "_" },
            topdelete = { text = "‾" },
            changedelete = { text = "~" },
        },
    },
}
