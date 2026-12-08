return {
    {
        "lewis6991/gitsigns.nvim",
        config = function()
            require("gitsigns").setup({
                on_attach = function(bufnr)
                    local gs = require("gitsigns")

                    local function map(mode, lhs, rhs, desc)
                        vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = "Git: " .. desc })
                    end

                    -- Navigate hunks
                    map("n", "]c", function() gs.nav_hunk("next") end, "Next hunk")
                    map("n", "[c", function() gs.nav_hunk("prev") end, "Previous hunk")

                    -- Stage / reset / preview
                    map("n", "<leader>hs", gs.stage_hunk, "Stage hunk")
                    map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
                    map("v", "<leader>hs", function()
                        gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
                    end, "Stage selection")
                    map("v", "<leader>hr", function()
                        gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
                    end, "Reset selection")
                    map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")

                    -- Info
                    map("n", "<leader>hb", function() gs.blame_line({ full = true }) end, "Blame line")
                    map("n", "<leader>hd", gs.diffthis, "Diff this")
                end,
            })
        end,
    },
}
