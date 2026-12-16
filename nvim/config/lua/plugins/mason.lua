return {
	{
		'mason-org/mason.nvim',
		opts = {
			ui = {
				icons = {
					package_installed = '●',
					package_pending = '◑',
					package_uninstalled = '○',
				},
			},
		},
	},
	{
		'mason-org/mason-lspconfig.nvim',
		dependencies = {
			'mason-org/mason.nvim',
			'neovim/nvim-lspconfig',
		},
		opts = {
			ensure_installed = {
				'ansiblels',
				'clangd',
				'emmet_ls',
				'intelephense',
				'jdtls',
				'lemminx',
				'lua_ls',
				-- prettierd?
				'pyright',
				'rust_analyzer',
				-- stylua?
				'svelte',
				'texlab',
				'ts_ls',
			},
		},
	},
	{
		-- installs non-LSP tools (mason-lspconfig above only handles language servers)
		'WhoIsSethDaniel/mason-tool-installer.nvim',
		dependencies = { 'mason-org/mason.nvim' },
		opts = {
			ensure_installed = {
				-- debug adapters (see plugins/dap.lua; python uses debugpy via uv instead)
				'codelldb',
				'java-debug-adapter',
				'js-debug-adapter',
			},
		},
	},
}
