return {
    "projekt0n/github-nvim-theme",
    name = "github-theme",
    lazy = false,
    priority = 1000,
    config = function()
        require("github-theme").setup({
            options = {
                transparent = false,
                terminal_colors = true,
                dim_inactive = false,
                styles = {
                    comments = "italic",
                    functions = "NONE",
                    keywords = "bold",
                    variables = "NONE",
                },
            },
        })

        vim.cmd("colorscheme github_dark_colorblind")
    end,
}
