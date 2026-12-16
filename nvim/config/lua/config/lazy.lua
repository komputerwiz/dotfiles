-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
	local out = vim.fn.system({ 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ 'Failed to clone lazy.nvim:\n', 'ErrorMsg' },
			{ out, 'WarningMsg' },
			{ '\nPress any key to exit...' },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require('lazy').setup({
	spec = {
		-- load lua/plugins/*.lua
		{ import = 'plugins' },
	},
	install = {
		-- install missing plugins on startup
		missing = true,
		-- colorscheme that will be used when installing plugins (before remaining config is loaded)
		-- 'habamax' is auto-appended by lazy.nvim and will be used if catppuccin isn't installed yet
		colorscheme = { 'catppuccin-nvim' },
	},
	performance = {
		rtp = {
			-- oil.nvim replaces netrw; the rest are unused
			disabled_plugins = {
				'gzip',
				'netrwPlugin',
				'tarPlugin',
				'tohtml',
				'tutor',
				'zipPlugin',
			},
		},
	},
	checker = {
		-- automatically check for plugin updates on startup
		enabled = false,
		-- only once per day
		frequency = 86400,
	},
})
