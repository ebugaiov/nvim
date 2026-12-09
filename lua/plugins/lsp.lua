return {
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			-- Apply to every server.
			vim.lsp.config("*", {
				capabilities = capabilities,
			})

			-- Lua: teach the server about the Neovim runtime so `vim.*` resolves.
			vim.lsp.config("lua_ls", {
				on_init = function(client)
					if client.workspace_folders then
						local path = client.workspace_folders[1].name
						if
							path ~= vim.fn.stdpath("config")
							and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
						then
							return
						end
					end

					client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua, {
						runtime = {
							version = "LuaJIT",
							path = {
								"lua/?.lua",
								"lua/?/init.lua",
							},
						},
						workspace = {
							checkThirdParty = false,
							library = {
								vim.env.VIMRUNTIME,
								vim.api.nvim_get_runtime_file("lua/lspconfig", false)[1],
							},
						},
					})
				end,
				settings = {
					Lua = {
						codeLens = { enable = true },
						hint = { enable = true, semicolon = "Disable" },
					},
				},
			})

			-- Go.
			vim.lsp.config("gopls", {
				settings = {
					gopls = {
						usePlaceholders = true,
						staticcheck = true,
						gofumpt = true,
						analyses = {
							unusedparams = true,
							shadow = true,
						},
					},
				},
			})

			-- Python: basedpyright for types/completion, ruff for lint/format.
			vim.lsp.config("basedpyright", {
				settings = {
					basedpyright = {
						typeCheckingMode = "standard",
						disableTaggedHints = true,
						analysis = {
							autoImportCompletions = true,
							autoSearchPaths = true,
						},
					},
				},
			})

			vim.lsp.config("ruff", {})

			-- Ansible.
			vim.lsp.config("ansiblels", {
				root_markers = {
					{ "ansible.cfg", ".ansible-lint" },
					"galaxy.yml",
					"requirements.yml",
					".git",
				},
				settings = {
					ansible = {
						python = {
							interpreterPath = "/opt/homebrew/opt/ansible/libexec/bin/python",
						},
						ansible = {
							path = "ansible",
						},
						executionEnvironment = {
							enabled = false,
						},
						validation = {
							enabled = true,
							lint = {
								enabled = true,
								path = "ansible-lint",
							},
						},
					},
				},
			})

			vim.lsp.enable({ "lua_ls", "gopls", "ruff", "basedpyright", "ansiblels" })

			-- Diagnostics UI.
			vim.diagnostic.config({
				virtual_text = { spacing = 4, source = "if_many" },
				signs = true,
				underline = true,
				update_in_insert = false,
				severity_sort = true,
				float = { border = "rounded", source = true },
			})

			-- Buffer-local keymaps when a server attaches.
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
				callback = function(event)
					local map = function(keys, func, desc)
						vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
					end

					map("gd", vim.lsp.buf.definition, "Goto definition")
					map("gD", vim.lsp.buf.declaration, "Goto declaration")
					map("gr", vim.lsp.buf.references, "Goto references")
					map("gi", vim.lsp.buf.implementation, "Goto implementation")
					map("K", vim.lsp.buf.hover, "Hover documentation")
					map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
					map("<leader>ca", vim.lsp.buf.code_action, "Code action")
					map("<leader>f", function()
						vim.lsp.buf.format({ async = true })
					end, "Format buffer")

					map("[d", function()
						vim.diagnostic.jump({ count = -1, float = true })
					end, "Previous diagnostic")
					map("]d", function()
						vim.diagnostic.jump({ count = 1, float = true })
					end, "Next diagnostic")
					map("<leader>td", vim.diagnostic.open_float, "Toggle diagnostic float")
					map("<leader>ds", vim.lsp.buf.document_symbol, "Document symbols")
					map("<leader>ws", vim.lsp.buf.workspace_symbol, "Workspace symbols")
				end,
			})
		end,
	},
}
