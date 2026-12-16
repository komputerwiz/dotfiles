return {
	{
		'folke/which-key.nvim',
		event = 'VeryLazy',

		keys = {
			{
				'<Leader>?',
				function()
					require('which-key').show({ global = false })
				end,
				desc = 'Buffer-local keymaps (which-key)',
			},
		},

		---@module 'which-key'
		---@type wk.Opts
		opts = {
			-- labels for key prefixes; the individual mappings supply their own descriptions
			spec = {
				{ '<Leader>a', group = 'AI' },
				{ '<Leader>f', group = 'Find (Telescope)' },
				{ '<Leader>g', group = 'Git' },
				{ '<Leader>h', group = 'Hunk' },
				{ '<Leader>t', group = 'Toggle' },
				{ '<LocalLeader>', group = 'Buffer-local' },
				{ '<LocalLeader>w', group = 'LSP workspace' },
			},
		},
	},
}
