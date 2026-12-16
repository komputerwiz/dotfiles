return {
	{
		-- configures the Lua language server for editing Neovim config and plugins
		'folke/lazydev.nvim',
		ft = 'lua',
		opts = {
			library = {
				{ path = '${3rd}/luv/library', words = { 'vim%.uv' } },
			},
		},
	},

	{
		'neovim/nvim-lspconfig',

		dependencies = {
			'hrsh7th/cmp-nvim-lsp',
		},

		config = function()
			vim.lsp.config('*', {
				capabilities = require('cmp_nvim_lsp').default_capabilities(),
			})

			vim.lsp.config('emmet_ls', {
				filetypes = {
					-- markup/templates
					'html',
					'htmldjango',
					'pug',
					'svelte',
					'twig',
					'vue',
					-- scripts
					'javascript',
					'typescriptreact',
					'javascriptreact',
					-- stylesheets
					'css',
					'less',
					'sass',
					'scss',
				},
				-- init_options = {
				-- 	html = {
				-- 		options = {
				-- 			["bem.enabled"] = true,
				-- 		},
				-- 	},
				-- },
			})

			vim.lsp.config('intelephense', {
				init_options = {
					globalStoragePath = os.getenv('HOME') .. '/.local/share/intelephense',
				},
				-- the license key is set in plugin/system.vim from dotter variables in local.toml; that file is
				-- sourced after plugin specs are configured, so the key has to be read lazily at server start
				before_init = function(params)
					local key = vim.g.intelephense_license_key
					if key and key ~= '' then
						params.initializationOptions = params.initializationOptions or {}
						params.initializationOptions.licenseKey = key
					end
				end,
			})

			vim.lsp.config('jdtls', {
				cmd = { 'jdtls' },
				-- load the java-debug-adapter plugin (installed by mason-tool-installer) so that nvim-dap can debug Java;
				-- looked up at server start so that it's found right after the first install, too
				before_init = function(params)
					local jars = vim.fn.glob(
						vim.fn.stdpath('data')
							.. '/mason/packages/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar',
						true,
						true
					)
					params.initializationOptions = params.initializationOptions or {}
					params.initializationOptions.bundles = jars
				end,
			})

			if not vim.env.WORKSPACE then
				vim.env.WORKSPACE = vim.env.HOME .. '/ws/jdtls'
			end

			vim.lsp.config('lua_ls', {
				settings = {
					Lua = {
						runtime = {
							version = 'LuaJIT',
						},
					},
				},
			})

			local attach_group = vim.api.nvim_create_augroup('user_lsp_attach', { clear = true })

			vim.api.nvim_create_autocmd('LspAttach', {
				group = attach_group,
				callback = function(args)
					local buf = args.buf
					local client = assert(vim.lsp.get_client_by_id(args.data.client_id))

					local function map(lhs, rhs, desc)
						vim.keymap.set('n', lhs, rhs, { buffer = buf, silent = true, desc = desc })
					end

					-- NOTE: see :h lsp-defaults
					map('grD', vim.lsp.buf.declaration, 'LSP: Go to declaration')

					-- register the Java debug adapter (nvim-jdtls drives it through the jdtls client)
					if client.name == 'jdtls' then
						require('jdtls').setup_dap({ hotcodereplace = 'auto' })
					end

					map('<LocalLeader>d', vim.diagnostic.open_float, 'LSP Diagnostics: open float')
					map('<LocalLeader>q', vim.diagnostic.setloclist, 'LSP Diagnostics: open loclist')

					if client:supports_method('workspace/workspaceFolders') then
						map('<LocalLeader>wa', vim.lsp.buf.add_workspace_folder, 'LSP Workspace: add folder')
						map('<LocalLeader>wr', vim.lsp.buf.remove_workspace_folder, 'LSP Workspace: remove folder')
						map('<LocalLeader>wl', function()
							print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
						end, 'LSP Workspace: list folders')
					end

					if client:supports_method('textDocument/documentHighlight', buf) then
						-- one group per buffer so that attaching a second buffer doesn't clear the first one's autocmds
						local group = vim.api.nvim_create_augroup('user_lsp_document_highlight_' .. buf, { clear = true })

						vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
							group = group,
							buffer = buf,
							callback = vim.lsp.buf.document_highlight,
						})

						vim.api.nvim_create_autocmd('CursorMoved', {
							group = group,
							buffer = buf,
							callback = vim.lsp.buf.clear_references,
						})
					end
				end,
			})

			vim.api.nvim_create_autocmd('LspDetach', {
				group = attach_group,
				callback = function(args)
					-- only clean up once the last client that can highlight has detached
					local remaining = vim.lsp.get_clients({ bufnr = args.buf, method = 'textDocument/documentHighlight' })
					remaining = vim.tbl_filter(function(c)
						return c.id ~= args.data.client_id
					end, remaining)

					if #remaining == 0 then
						pcall(vim.api.nvim_del_augroup_by_name, 'user_lsp_document_highlight_' .. args.buf)
						vim.api.nvim_buf_call(args.buf, vim.lsp.buf.clear_references)
					end
				end,
			})
		end,
	},
}
