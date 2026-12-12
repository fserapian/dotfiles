return {
    "lewis6991/gitsigns.nvim",

    event = { "BufReadPre", "BufNewFile" },

    opts = {
        current_line_blame = false,

        signs = {
            add = { text = "+" },
            change = { text = "│" },
            delete = { text = "_" },
            topdelete = { text = "‾" },
            changedelete = { text = "~" },
        },

        on_attach = function(bufnr)
            local gs = require("gitsigns")

            local function map(keys, func, desc)
                vim.keymap.set("n", keys, func, {
                    buffer = bufnr,
                    desc = desc,
                })
            end

            map("]h", function()
                gs.nav_hunk("next")
            end, "Next Git hunk")

            map("[h", function()
                gs.nav_hunk("prev")
            end, "Previous Git hunk")

            map("<leader>gp", gs.preview_hunk, "Preview hunk")
            map("<leader>gh", gs.stage_hunk, "Stage hunk")
            map("<leader>gr", gs.reset_hunk, "Reset hunk")
            map("<leader>gb", gs.blame_line, "Git blame")
            map("<leader>gt", gs.toggle_current_line_blame, "Toggle inline blame")
            map("<leader>gd", gs.diffthis, "Git diff")
        end,
    },
}
