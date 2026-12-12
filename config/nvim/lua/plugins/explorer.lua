return {
    "stevearc/oil.nvim",

    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    lazy = false,

    keys = {
        {
            "-",
            "<cmd>Oil<CR>",
            desc = "Open parent directory",
        },
        {
            "<leader>e",
            "<cmd>Oil --float<CR>",
            desc = "Open file explorer",
        },
    },

    opts = {
        default_file_explorer = true,

        columns = {
            "icon",
        },

        view_options = {
            show_hidden = true,
        },

        skip_confirm_for_simple_edits = false,

        float = {
            padding = 2,
            border = "rounded",
        },
    },
}
