return {
	"stevearc/conform.nvim",
	opts = {
		formatters_by_ft = {
			python = { "ruff_format" },
			go = { "gofumpt" },
			javascript = { "prettier" },
			javascriptreact = { "prettier" },
			typescript = { "prettier" },
			typescriptreact = { "prettier" },
			html = { "prettier" },
			css = { "prettier" },
			scss = { "prettier" },
			json = { "prettier" },
			-- Conform matches compound filetypes by their parts, so
			-- `yaml.ansible` resolves to `yaml` and is formatted too.
			yaml = { "prettier" },
			markdown = { "prettier" },
		},
		-- Conform owns formatting: never let an LSP formatter run as well.
		default_format_opts = { lsp_format = "never", timeout_ms = 1000 },
		format_on_save = { timeout_ms = 1000, lsp_format = "never" },
		notify_on_error = true,
	},
	config = function(_, opts)
		require("conform").setup(opts)

		vim.keymap.set("n", "<leader>f", function()
			require("conform").format({ async = true, lsp_format = "never" })
		end, { desc = "Format buffer" })
	end,
}
