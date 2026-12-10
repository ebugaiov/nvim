return {
	{
		"folke/trouble.nvim",
		cmd = "Trouble",
		-- Trouble's README suggests <leader>x* and <leader>c* mappings, but those
		-- prefixes already belong to the close-buffer (<leader>x) and code-action
		-- (<leader>ca) mappings and would delay them. Everything lives under
		-- <leader>t instead, reusing the existing <leader>t diagnostics prefix.
		keys = {
			{ "<leader>tt", "<cmd>Trouble diagnostics toggle<cr>", desc = "Trouble: Workspace diagnostics" },
			{ "<leader>tT", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Trouble: Buffer diagnostics" },
			{ "<leader>ts", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Trouble: Document symbols" },
			{ "<leader>tl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", desc = "Trouble: LSP definitions/references" },
			{ "<leader>tq", "<cmd>Trouble qflist toggle<cr>", desc = "Trouble: Quickfix list" },
			{ "<leader>tQ", "<cmd>Trouble loclist toggle<cr>", desc = "Trouble: Location list" },
		},
		opts = {},
	},
}
