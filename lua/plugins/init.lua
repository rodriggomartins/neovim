return {
    -- Tema Nordic (descomente para usar)
    -- {
    --     'AlexvZyl/nordic.nvim',
    --     lazy = false,
    --     priority = 1000,
    --     config = function()
    --         require('nordic').load()
    --     end
    -- },

    -- Tema Neomodern (coleção de temas modernos)
    {
        "casedami/neomodern.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("neomodern").setup({
                theme = "moon", -- 'moon' | 'iceclimber' | 'gyokuro' | 'hojicha' | 'roseprime'
                bg = "default", -- 'default' | 'alt' | 'transparent'
                gutter = {
                    cursorline = false,
                    dark = false,
                },
                diagnostics = {
                    darker = true,
                    undercurl = true,
                    background = true,
                },
            })
            require("neomodern").load()
        end,
    },
}
