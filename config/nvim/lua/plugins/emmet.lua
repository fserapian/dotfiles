return {
    "mattn/emmet-vim",

    ft = {
        "html",
        "css",
        "scss",
        "javascriptreact",
        "typescriptreact",
        "liquid",
        "php",
    },

    init = function()
        vim.g.user_emmet_leader_key = ","

        vim.g.user_emmet_settings = {
            variables = {
                lang = "en",
            },
            liquid = {
                extends = "html",
            },
        }
    end,
}
