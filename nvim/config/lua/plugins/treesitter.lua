return {
	{
		'nvim-treesitter/nvim-treesitter',
		-- the `main` branch is a rewrite with a different API than `master`
		branch = 'main',
		lazy = false,
		build = ':TSUpdate',
		config = function()
			local nvim_treesitter = require('nvim-treesitter')
			local parsers = require('nvim-treesitter.parsers')

			-- start highlighting and enable indent/fold expressions for a buffer
			local function activate(buf, language)
				if not vim.api.nvim_buf_is_valid(buf) then
					return false
				end

				if not pcall(vim.treesitter.start, buf, language) then
					return false
				end

				vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

				-- only claim folding when nothing else (e.g. a built-in ftplugin) has done so already
				for _, win in ipairs(vim.fn.win_findbuf(buf)) do
					if vim.wo[win].foldmethod == 'manual' then
						vim.wo[win].foldmethod = 'expr'
						vim.wo[win].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
					end
				end

				return true
			end

			-- automatically install and activate treesitter parsers for supported languages
			vim.api.nvim_create_autocmd('FileType', {
				group = vim.api.nvim_create_augroup('treesitter_autostart', { clear = true }),
				callback = function(event)
					local filetype = event.match
					local language = vim.treesitter.language.get_lang(filetype)
					if not language then
						return
					end

					-- parser already installed (or bundled with Neovim)
					if activate(event.buf, language) then
						return
					end

					-- otherwise install it if one exists for this language
					if not parsers[language] then
						return
					end

					nvim_treesitter.install({ language }):await(function(err)
						if err then
							vim.notify(
								('Treesitter install error for language: %s error: %s'):format(language, err),
								vim.log.levels.WARN
							)
							return
						end

						vim.schedule(function()
							activate(event.buf, language)
						end)
					end)
				end,
			})
		end,
	},
}
