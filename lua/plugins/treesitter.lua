-- Parsers cover the languages with an LSP configured in lua/plugins/lsp.lua
-- (Lua, Go, Python, Ansible YAML), plus the filetypes used to edit this config.
local parsers = {
	"lua",
	"go",
	"python",
	"yaml",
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
			-- "yaml.ansible" resolves to the "yaml" parser but is its own filetype.
			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
				pattern = { "lua", "go", "python", "yaml", "yaml.ansible", "vim", "vimdoc", "query", "bash" },
				callback = function(event)
					pcall(vim.treesitter.start, event.buf)
				end,
			})
		end,
	},
}
