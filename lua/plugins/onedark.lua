return {
    {
        "navarasu/onedark.nvim",
        config = function()
            require("onedark").setup({
                transparent = true,
                highlights = {
                    -- Solid background for all floating windows
                    NormalFloat = { fg = "$fg", bg = "$bg_d" },
                    FloatBorder = { fg = "$blue", bg = "$bg_d" },
                    FloatTitle  = { fg = "$blue", bg = "$bg_d", fmt = "bold" },

                    -- dressing uses Telescope for vim.ui.select, so its
                    -- Normal groups need a background too
                    TelescopeNormal        = { fg = "$fg", bg = "$bg_d" },
                    TelescopeBorder        = { fg = "$blue", bg = "$bg_d" },
                    TelescopePromptNormal  = { fg = "$fg", bg = "$bg_d" },
                    TelescopePromptBorder  = { fg = "$blue", bg = "$bg_d" },
                    TelescopeResultsNormal = { fg = "$fg", bg = "$bg_d" },
                    TelescopeResultsBorder = { fg = "$blue", bg = "$bg_d" },
                    TelescopePreviewNormal = { fg = "$fg", bg = "$bg_d" },
                    TelescopePreviewBorder = { fg = "$blue", bg = "$bg_d" },
                    TelescopeTitle         = { fg = "$blue", bg = "$bg_d", fmt = "bold" },

                    -- neo-tree add/rename popups (pre-defined here so
                    -- neo-tree's `highlight default` does not override them)
                    NeoTreeFloatNormal = { fg = "$fg", bg = "$bg_d" },
                    NeoTreeFloatBorder = { fg = "$blue", bg = "$bg_d" },
                    NeoTreeFloatTitle  = { fg = "$blue", bg = "$bg_d", fmt = "bold" },
                    NeoTreeTitleBar    = { fg = "$blue", bg = "$bg_d", fmt = "bold" },

                    -- snacks.nvim dashboard (matches the transparent theme)
                    SnacksDashboardNormal  = { fg = "$fg", bg = "none" },
                    SnacksDashboardHeader  = { fg = "$blue" },
                    SnacksDashboardIcon    = { fg = "$blue" },
                    SnacksDashboardDesc    = { fg = "$fg" },
                    SnacksDashboardKey     = { fg = "$orange", fmt = "bold" },
                    SnacksDashboardFooter  = { fg = "$grey" },
                    SnacksDashboardSpecial = { fg = "$purple" },
                    SnacksDashboardTitle   = { fg = "$blue", fmt = "bold" },
                    SnacksDashboardDir     = { fg = "$grey" },
                    SnacksDashboardFile    = { fg = "$fg" },
                },
            })
            require("onedark").load()
        end
    }
}
