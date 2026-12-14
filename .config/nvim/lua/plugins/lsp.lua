return {
    "neovim/nvim-lspconfig",

    dependencies = {
        "saghen/blink.cmp",
    },

    config = function()
        -- C/C++ language server
        vim.lsp.config("clangd", {
            cmd = {
                "clangd",
                "--background-index",
                "--clang-tidy",
            },

            capabilities =
                require("blink.cmp").get_lsp_capabilities(),
        })

        -- Grammar and spell checking
        vim.lsp.config("harper_ls", {
            cmd = {
                vim.fn.expand("~/.local/bin/harper-ls"),
                "--stdio",
            },

            filetypes = {
                "markdown",
                "text",
                "gitcommit",
                "c",
                "cpp",
                "h",
                "hpp",
                "lua",
                "python",
                "rust",
                "java",
            },

            root_dir = function(bufnr, on_dir)
                local root = vim.fs.root(bufnr, {
                    ".harper-dictionary.txt",
                    ".git",
                })

                on_dir(root or vim.fn.fnamemodify(
                    vim.api.nvim_buf_get_name(bufnr), ":p:h"
                ))
            end,

            workspace_required = false,

            settings = {
                ["harper-ls"] = {
                    dialect = "American",
                    diagnosticSeverity = "hint",

                    linters = {
                        SpellCheck = true,
                        SentenceCapitalization = true,
                        LongSentences = false,
                    },
                },
            },
        })

        -- Enable language servers
        -- Automatically start clangd
vim.lsp.enable("clangd")

-- Automatically start Harper
vim.api.nvim_create_autocmd({ "FileType", "BufEnter" }, {
    group = vim.api.nvim_create_augroup("HarperLSP", {
        clear = true,
    }),

    callback = function(event)
        local filetypes = {
            "markdown",
            "text",
            "gitcommit",
            "c",
            "cpp",
            "lua",
            "python",
            "rust",
            "java",
        }

        if vim.bo[event.buf].buftype ~= "" then
            return
        end

        if not vim.tbl_contains(
            filetypes, vim.bo[event.buf].filetype
        ) then
            return
        end

        local root = vim.fs.root(event.buf, {
            ".harper-dictionary.txt",
            ".git",
        })

        root = root or vim.fn.fnamemodify(
            vim.api.nvim_buf_get_name(event.buf), ":p:h"
        )

        vim.lsp.start(
            vim.tbl_extend("force", vim.lsp.config.harper_ls, {
                name = "harper_ls",
                root_dir = root,
            }),
            {
                bufnr = event.buf,
            }
        )
    end,
})

        -- Language server keybindings
        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(event)
                local opts = {
                    buffer = event.buf,
                }

                vim.keymap.set("n", "gd",
                    vim.lsp.buf.definition, opts)

                vim.keymap.set("n", "gr",
                    vim.lsp.buf.references, opts)

                vim.keymap.set("n", "K",
                    vim.lsp.buf.hover, opts)

                vim.keymap.set("n", "<leader>rn",
                    vim.lsp.buf.rename, opts)

                vim.keymap.set("n", "<leader>ca",
                    vim.lsp.buf.code_action, opts)

                vim.keymap.set("n", "<leader>d",
                    vim.diagnostic.open_float, opts)
            end,
        })
    end,
}
