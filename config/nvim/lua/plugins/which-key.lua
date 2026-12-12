return {
    "folke/which-key.nvim",
    event = "VeryLazy",

    opts = {
        preset = "modern",
        delay = 300,

        spec = {
            { "<leader>f", group = "Find" },
            { "<leader>g", group = "Git" },
            { "<leader>s", group = "Splits" },
            { "<leader>c", group = "Code" },
            { "<leader>r", group = "Refactor" },
            { "<leader>t", group = "Terminal" },
        },
    },
}
