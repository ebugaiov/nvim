return {
    {
        "mason-org/mason.nvim",
        config = function()
            require("mason").setup()

            -- mason.nvim v2 has no `ensure_installed` for non-LSP packages, and
            -- mason-lspconfig only accepts lspconfig server names. Install the
            -- formatter CLI tools through the registry API instead (no-op when
            -- already installed). Mirrors mason-lspconfig's own guards.
            if #vim.api.nvim_list_uis() > 0 then
                local registry = require("mason-registry")
                for _, name in ipairs({ "prettier", "gofumpt" }) do
                    local ok, pkg = pcall(registry.get_package, name)
                    if ok and not pkg:is_installed() and not pkg:is_installing() then
                        pkg:install()
                    end
                end
            end
        end
    },
    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            "mason-org/mason.nvim",
        },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = { "lua_ls", "gopls", "ruff", "basedpyright", "ansiblels" },
            })
        end
    }
}
