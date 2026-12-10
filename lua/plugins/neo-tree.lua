return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional, but recommended
    },
    lazy = false, -- neo-tree will lazily load itself
    config = function()
      -- Build Nerd Font (Font Awesome) glyphs from codepoints so they are not
      -- lost to encoding issues.
      local function nf(cp)
        return vim.fn.nr2char(cp)
      end

      require("neo-tree").setup({
        -- Add / rename inputs use a rounded floating popup to match dressing
        popup_border_style = "rounded",
        default_component_configs = {
          git_status = {
            symbols = {
              added     = nf(0xf067), -- nf-fa-plus        (green)
              modified  = nf(0xf040), -- nf-fa-pencil      (yellow)
              deleted   = nf(0xf1f8), -- nf-fa-trash       (red)
              renamed   = nf(0xf061), -- nf-fa-arrow_right (yellow)
              untracked = nf(0xf128), -- nf-fa-question    (orange)
              ignored   = nf(0xf070), -- nf-fa-eye_slash   (gray)
              unstaged  = nf(0xf111), -- nf-fa-circle      (orange)
              staged    = nf(0xf00c), -- nf-fa-check       (green)
              conflict  = nf(0xf071), -- nf-fa-warning     (orange, bold)
            },
          },
          diagnostics = {
            symbols = {
              error = nf(0xf057), -- nf-fa-times_circle
              warn  = nf(0xf071), -- nf-fa-warning
              info  = nf(0xf05a), -- nf-fa-info_circle
              hint  = nf(0xf0eb), -- nf-fa-lightbulb_o
            },
          },
        },
      })
    end,
  },
}
