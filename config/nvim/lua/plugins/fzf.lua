return {
    "ibhagwan/fzf-lua",

    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    keys = {
        { "<leader>ff", "<cmd>FzfLua files<CR>", desc = "Find files" },
        { "<leader>fg", "<cmd>FzfLua live_grep<CR>", desc = "Search content" },
        { "<leader>fb", "<cmd>FzfLua buffers<CR>", desc = "Find buffers" },
        { "<leader>fr", "<cmd>FzfLua oldfiles<CR>", desc = "Recent files" },
        { "<leader>fc", "<cmd>FzfLua commands<CR>", desc = "Find commands" },
        { "<leader>fh", "<cmd>FzfLua helptags<CR>", desc = "Find help" },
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
