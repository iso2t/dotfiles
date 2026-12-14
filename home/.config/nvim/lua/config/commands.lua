-- Format the entire C/C++ project
vim.api.nvim_create_user_command("FormatProject", function()
    -- Save all modified files before formatting
    local saved, err = pcall(vim.cmd, "wall")

    if not saved then
        vim.notify(
            "Failed to save files: " .. tostring(err),
            vim.log.levels.ERROR
        )
        return
    end

    -- Locate the Git repository root
    local root = vim.system({
        "git", "rev-parse", "--show-toplevel",
    }, { text = true }):wait()

    if root.code ~= 0 then
        vim.notify(
            "Not inside a Git repository.",
            vim.log.levels.ERROR
        )
        return
    end

    local directory = vim.trim(root.stdout)

    -- Find tracked source files
    local result = vim.system({
        "git", "ls-files", "-z", "--",
        "*.c",
        "*.cpp",
        "*.h",
        "*.hpp",
        "*.cc",
        "*.cxx",
    }, { cwd = directory }):wait()

    if result.code ~= 0 then
        vim.notify("Failed to list project files.",
            vim.log.levels.ERROR)
        return
    end

    local files = vim.split(result.stdout, "\0", {
        plain = true,
        trimempty = true,
    })

    local formatted = 0
    local failed = 0

    -- Format each source file
    for _, file in ipairs(files) do
        local path = directory .. "/" .. file

        if vim.fn.filereadable(path) == 1 then
            local format = vim.system({
                "clang-format",
                "-i",
                "--style=file",
                "--fallback-style=none",
                path,
            }):wait()

            if format.code == 0 then
                formatted = formatted + 1
            else
                failed = failed + 1
            end
        end
    end

    -- Reload open buffers
    vim.cmd("checktime")

    vim.notify(
        string.format(
            "Formatting complete: %d successful, %d failed.",
            formatted,
            failed
        ),
        failed > 0 and vim.log.levels.WARN
            or vim.log.levels.INFO
    )
end, {
    desc = "Format the entire C/C++ project",
})
