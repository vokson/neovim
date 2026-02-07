return {
	{
		"neovim/nvim-lspconfig",
		opts = {
			inlay_hints = { enabled = false }, -- Убрать подсказки в коде
			servers = {
				-- Ensure tsserver is configured to use the Vue plugin
				tsserver = {
					-- ... other tsserver options ...
					init_options = {
						plugins = {
							{
								name = "@vue/typescript-plugin",
								location = "", -- location can be an empty string if installed globally
								languages = { "vue" },
							},
						},
						-- Recommended setting for Vue 3 + TypeScript
						vue = {
							hybridMode = false,
						},
					},
					filetypes = {
						"typescript",
						"javascript",
						"javascriptreact",
						"typescriptreact",
						"vue",
					},
				},
				-- Configure the main vue language server
				-- The name in lspconfig is typically `vue_ls` or `vue-language-server`
				vue_ls = {
					filetypes = { "vue" },
				},
			},
		},
	},
}
