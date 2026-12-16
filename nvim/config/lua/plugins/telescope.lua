local function builtin(name, opts)
	return function()
		require('telescope.builtin')[name](opts)
	end
end

return {
	{
		'nvim-telescope/telescope.nvim',
		dependencies = {
			'nvim-lua/plenary.nvim',
			'nvim-telescope/telescope-file-browser.nvim',
			{ 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
		},

		cmd = 'Telescope',

		keys = {
			{ '<C-p>', builtin('find_files'), desc = 'Telescope: Files' },

			{ '<Leader>fb', builtin('buffers'), desc = 'Telescope: Buffers' },
			{ '<Leader>fd', builtin('diagnostics', { bufnr = 0 }), desc = 'Telescope: Diagnostics (buffer)' },
			{ '<Leader>fD', builtin('diagnostics'), desc = 'Telescope: Diagnostics (workspace)' },
			{
				'<Leader>fe',
				function()
					require('telescope').extensions.file_browser.file_browser()
				end,
				desc = 'Telescope: File browser',
			},
			{ '<Leader>ff', builtin('git_files'), desc = 'Telescope: Git Files' },
			{ '<Leader>fg', builtin('live_grep'), desc = 'Telescope: Grep' },
			{ '<Leader>fh', builtin('help_tags'), desc = 'Telescope: Help tags' },
			{ '<Leader>fs', builtin('lsp_document_symbols'), desc = 'Telescope: Document symbols' },
			{ '<Leader>fS', builtin('lsp_workspace_symbols'), desc = 'Telescope: Workspace symbols' },
		},

		opts = {
			pickers = {
				buffers = {
					theme = 'ivy',
				},
				find_files = {
					hidden = true,
				},
				lsp_document_symbols = {
					theme = 'cursor',
				},
				lsp_workspace_symbols = {
					theme = 'cursor',
				},
			},
			extensions = {
				file_browser = {
					hidden = true,
					-- oil.nvim handles directory buffers
					hijack_netrw = false,
					theme = 'ivy',
				},
			},
		},

		config = function(_, opts)
			local telescope = require('telescope')

			telescope.setup(opts)
			telescope.load_extension('fzf')
			telescope.load_extension('file_browser')
		end,
	},
}
