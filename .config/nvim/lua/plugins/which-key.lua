return {
    "folke/which-key.nvim",

    event = "VeryLazy",

    opts = {
        preset = "modern",
        delay = 300,

        spec = {
            { "<leader>f", group = "Find" },
            { "<leader>g", group = "Git" },
            { "<leader>c", group = "Code" },
            { "<leader>r", group = "Refactor" },
        },
    },
}
