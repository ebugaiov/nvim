-- Parsers cover the languages with an LSP configured in lua/plugins/lsp.lua
-- (Lua, Go, Python), plus the filetypes used to edit this config itself.
local parsers = {
	"lua",
	"go",
	"python",
	"vim",
	"vimdoc",
	"query",
	"bash",
}

return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false, -- nvim-treesitter does not support lazy-loading.
		build = ":TSUpdate",
		config = function()
			-- Installs any missing parsers (no-op if they are already present).
			require("nvim-treesitter").install(parsers)

			-- Neovim provides highlighting itself; enable it per filetype.
			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
				pattern = parsers,
				callback = function(event)
					pcall(vim.treesitter.start, event.buf)
				end,
			})
		end,
	},
}
