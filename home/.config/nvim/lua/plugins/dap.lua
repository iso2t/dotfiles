
return {
    "mfussenegger/nvim-dap",

    lazy = false,

    dependencies = {
        "rcarriga/nvim-dap-ui",
        "nvim-neotest/nvim-nio",
    },

    config = function()
        local dap = require("dap")
        local dapui = require("dapui")

        -- Debugging interface
        dapui.setup({
            layouts = {
                {
                    elements = {
                        { id = "scopes", size = 0.40 },
                        { id = "breakpoints", size = 0.20 },
                        { id = "stacks", size = 0.20 },
                        { id = "watches", size = 0.20 },
                    },
                    size = 50,
                    position = "right",
                },
                {
                    elements = {
                        { id = "console", size = 0.50 },
                        { id = "repl", size = 0.50 },
                    },
                    size = 12,
                    position = "bottom",
                },
            },

            controls = {
                enabled = true,
                element = "repl",
            },

            element_mappings = {
                breakpoints = {
                    toggle = { "t", "<2-LeftMouse>" },
                },
            },

            floating = {
                border = "rounded",
            },
        })

        -- Locate the LLDB debug adapter
        local adapter = vim.fn.exepath("lldb-dap")

        if adapter == "" then
            adapter = vim.fn.exepath("lldb-vscode")
        end

        if adapter ~= "" then
            dap.adapters.lldb = {
                type = "executable",
                command = adapter,
                name = "lldb",
            }
        else
            vim.notify(
                "LLDB debug adapter not found",
                vim.log.levels.WARN
            )
        end

        -- C++ debugging configuration
        dap.configurations.cpp = {
            {
                name = "Launch executable",
                type = "lldb",
                request = "launch",

                program = function()
                    local path = vim.fn.input(
                        "Executable: ",
                        vim.fn.getcwd() .. "/",
                        "file"
                    )

                    if path == "" then
                        return dap.ABORT
                    end

                    return path
                end,

                cwd = "${workspaceFolder}",
                stopOnEntry = false,

                args = function()
                    local input = vim.fn.input("Arguments: ")

                    return vim.split(input, "%s+", {
                        trimempty = true,
                    })
                end,
            },
        }

        -- Reuse the configuration for C
        dap.configurations.c = dap.configurations.cpp

        -- Automatically open debugging panels
        dap.listeners.after.event_initialized["dapui"] = function()
            dapui.open()
        end

        -- Breakpoint appearance
        vim.fn.sign_define("DapBreakpoint", {
            text = "●",
            texthl = "DiagnosticError",
        })

        vim.fn.sign_define("DapBreakpointCondition", {
            text = "◆",
            texthl = "DiagnosticWarn",
        })

        vim.fn.sign_define("DapStopped", {
            text = "▶",
            texthl = "DiagnosticInfo",
            linehl = "Visual",
        })

        -- Debugging shortcuts
        vim.keymap.set("n", "<F5>", dap.continue,
            { desc = "Start / continue debugging" })

        vim.keymap.set("n", "<F9>", dap.toggle_breakpoint,
            { desc = "Toggle breakpoint" })

        vim.keymap.set("n", "<F10>", dap.step_over,
            { desc = "Step over" })

        vim.keymap.set("n", "<F11>", dap.step_into,
            { desc = "Step into" })

        vim.keymap.set("n", "<S-F11>", dap.step_out,
            { desc = "Step out" })

        vim.keymap.set("n", "<F8>", dap.terminate,
            { desc = "Stop debugging" })

        vim.keymap.set("n", "<leader>du", dapui.toggle,
            { desc = "Toggle debugging interface" })

        vim.keymap.set("n", "<leader>de", dapui.eval,
            { desc = "Evaluate expression" })

        vim.keymap.set("n", "<leader>db", function()
            dap.set_breakpoint(
                vim.fn.input("Breakpoint condition: ")
            )
        end, { desc = "Conditional breakpoint" })
    end,
}
