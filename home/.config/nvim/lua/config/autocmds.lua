-- Recognize .co files as the "cloth" filetype
vim.filetype.add({
    extension = {
        co = "cloth",
    },
})

-- Connect clang-format to C and C++ files
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "c", "cpp" },
    callback = function()
        vim.bo.formatprg = "clang-format --style=file"
    end,
})

-- Automatically format C and C++ files on save
vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = {
        "*.c",
        "*.cpp",
        "*.h",
        "*.hpp",
        "*.cc",
        "*.cxx",
    },
    callback = function()
        local view = vim.fn.winsaveview()
        vim.cmd("silent! normal! gggqG")
        vim.fn.winrestview(view)
    end,
})
