local function shopify_files(directory)
    return function()
        local root = vim.fs.root(0, {
            "shopify.theme.toml",
            ".theme-check.yml",
            ".git",
        })

        if not root then
            vim.notify("Project root not found", vim.log.levels.WARN)
            return
        end

        local path = vim.fs.joinpath(root, directory)

        if vim.fn.isdirectory(path) == 0 then
            vim.notify("Directory not found: " .. directory, vim.log.levels.WARN)
            return
        end

        require("fzf-lua").files({ cwd = path })
    end
end

return {
    "ibhagwan/fzf-lua",

    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    keys = {
        -- General navigation
        { "<leader>ff", "<cmd>FzfLua files<CR>", desc = "Find files" },
        { "<leader>fg", "<cmd>FzfLua live_grep<CR>", desc = "Search content" },
        { "<leader>fb", "<cmd>FzfLua buffers<CR>", desc = "Find buffers" },
        { "<leader>fr", "<cmd>FzfLua oldfiles<CR>", desc = "Recent files" },
        { "<leader>fc", "<cmd>FzfLua commands<CR>", desc = "Find commands" },
        { "<leader>fh", "<cmd>FzfLua helptags<CR>", desc = "Find help" },

        -- Shopify navigation
        { "<leader>fs", shopify_files("sections"), desc = "Find sections" },
        { "<leader>fn", shopify_files("snippets"), desc = "Find snippets" },
        { "<leader>fa", shopify_files("assets"), desc = "Find assets" },
        { "<leader>ft", shopify_files("templates"), desc = "Find templates" },
        { "<leader>fl", shopify_files("locales"), desc = "Find translations" },
        { "<leader>fd", shopify_files("config"), desc = "Find theme config" },

        -- Git
        { "<leader>gc", "<cmd>FzfLua git_commits<CR>", desc = "Git commits" },
        { "<leader>gs", "<cmd>FzfLua git_status<CR>", desc = "Git status" },
    },

    opts = {
        winopts = {
            height = 0.85,
            width = 0.90,
            border = "rounded",
        },
    },
}
