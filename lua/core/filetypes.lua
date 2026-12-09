-- Map Ansible YAML files to the yaml.ansible filetype so ansiblels attaches.
-- Neovim does not detect this automatically; patterns run before extension checks.
vim.filetype.add({
	pattern = {
		[".*%.ansible%.ya?ml"] = "yaml.ansible",
		[".*/playbooks/.*%.ya?ml"] = "yaml.ansible",
		[".*/roles/.*/tasks/.*%.ya?ml"] = "yaml.ansible",
		[".*/roles/.*/handlers/.*%.ya?ml"] = "yaml.ansible",
		[".*/roles/.*/defaults/.*%.ya?ml"] = "yaml.ansible",
		[".*/roles/.*/vars/.*%.ya?ml"] = "yaml.ansible",
		[".*/roles/.*/meta/.*%.ya?ml"] = "yaml.ansible",
		[".*/group_vars/.*"] = "yaml.ansible",
		[".*/host_vars/.*"] = "yaml.ansible",
		[".*/molecule/.*/.*%.ya?ml"] = "yaml.ansible",
		[".*/tasks/.*%.ya?ml"] = "yaml.ansible",
		[".*/handlers/.*%.ya?ml"] = "yaml.ansible",
		[".*/inventory/.*%.ya?ml"] = "yaml.ansible",
		[".*/inventories/.*%.ya?ml"] = "yaml.ansible",
	},
})
