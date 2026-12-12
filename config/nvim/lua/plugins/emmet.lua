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

            html = {
                default_attributes = {
                    option = {
                        { value = vim.NIL },
                    },
                    textarea = {
                        {
                            id = vim.NIL,
                            name = vim.NIL,
                            cols = "10",
                            rows = "10",
                        },
                    },
                },

                snippets = {
                    ["html:5"] = table.concat({
                        "<!DOCTYPE html>",
                        '<html lang="${lang}">',
                        "<head>",
                        '\t<meta charset="${charset}">',
                        '\t<meta name="viewport" content="width=device-width, initial-scale=1.0">',
                        "\t<title></title>",
                        "</head>",
                        "<body>",
                        "\t${child}|",
                        "</body>",
                        "</html>",
                    }, "\n"),
                },
            },

            liquid = {
                extends = "html",
            },
        }
    end,
}
