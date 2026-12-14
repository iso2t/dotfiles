return {
    "sindrets/diffview.nvim",

    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    cmd = {
        "DiffviewOpen",
        "DiffviewClose",
        "DiffviewFileHistory",
    },

    keys = {
        {
            "<leader>gd",
            "<cmd>DiffviewOpen<cr>",
            desc = "View Git changes",
        },
        {
            "<leader>gh",
            "<cmd>DiffviewFileHistory<cr>",
            desc = "Repository history",
        },
        {
            "<leader>gf",
            "<cmd>DiffviewFileHistory %<cr>",
            desc = "Current file history",
        },
        {
            "<leader>gq",
            "<cmd>DiffviewClose<cr>",
            desc = "Close Git diff",
        },
    },

    opts = {},
}
