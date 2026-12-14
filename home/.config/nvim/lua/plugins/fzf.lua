
return {
    "ibhagwan/fzf-lua",

    cmd = "FzfLua",

    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    opts = {
        winopts = {
            height = 0.85,
            width = 0.85,
            row = 0.50,
            col = 0.50,
            border = "rounded",

            preview = {
                layout = "horizontal",
                horizontal = "right:55%",
            },
        },
    },

    keys = {
        {
            "<leader>ff",
            "<cmd>FzfLua files<cr>",
            desc = "Find files",
        },
        {
            "<leader>fg",
            "<cmd>FzfLua live_grep<cr>",
            desc = "Search project",
        },
        {
            "<leader>fb",
            "<cmd>FzfLua buffers<cr>",
            desc = "Find buffers",
        },
        {
            "<leader>fr",
            "<cmd>FzfLua oldfiles<cr>",
            desc = "Recent files",
        },
        {
            "<leader>fw",
            "<cmd>FzfLua grep_cword<cr>",
            desc = "Search word under cursor",
        },
        {
            "<leader>fs",
            "<cmd>FzfLua git_status<cr>",
            desc = "Find changed files",
        },
        {
            "<leader>fc",
            "<cmd>FzfLua git_commits<cr>",
            desc = "Find Git commits",
        },
        {
            "<leader>fh",
            "<cmd>FzfLua help_tags<cr>",
            desc = "Search Neovim help",
        },
    },
}
