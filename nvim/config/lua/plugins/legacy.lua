return {
	{ 'duggiefresh/vim-easydir', event = 'VeryLazy' },
	{
		'junegunn/vim-easy-align',
		keys = {
			{ 'ga', '<Plug>(EasyAlign)', mode = { 'n', 'x' }, remap = true, desc = 'EasyAlign' },
		},
	},
	{ 'ntpeters/vim-better-whitespace', event = { 'BufReadPost', 'BufNewFile' } },
	{ 'tpope/vim-abolish', event = 'VeryLazy' },
	{
		'tpope/vim-fugitive',
		cmd = {
			'Git',
			'Gcd', 'Glcd',
			'Ggrep', 'Glgrep',
			'Gclog', 'Gllog',
			'Ge', 'Gedit', 'Gpedit', 'Gsplit', 'Gvsplit', 'Gtabedit', 'Gdrop',
			'Gr', 'Gread',
			'Gdiffsplit', 'Ghdiffsplit', 'Gvdiffsplit',
			'Gw', 'Gwrite', 'Gwq',
			'GRemove', 'GUnlink', 'GDelete',
			'GMove', 'GRename',
			'GBrowse',
		},
		keys = {
			{ '<Leader>gl', '<Cmd>0Gclog<CR>', mode = 'n', desc = 'Open git log in quickfix' },
		},
	},
	{ 'tpope/vim-repeat', event = 'VeryLazy' },
	{ 'tpope/vim-unimpaired', event = 'VeryLazy' },

	{ 'jparise/vim-graphql', ft = 'graphql' },
	{ 'lumiliet/vim-twig', ft = 'twig' },
	{
		'nblock/vim-dokuwiki',
		ft = 'dokuwiki',
		init = function()
			-- Code block syntax highlighting
			vim.g.dokuwiki_fenced_languages = { 'bash=sh', 'javascript', 'php', 'ruby' }
		end,
	},
	{ 'vim-pandoc/vim-criticmarkup', ft = 'markdown' },
}
