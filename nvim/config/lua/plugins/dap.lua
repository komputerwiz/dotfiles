local function dap(name)
	return function()
		require('dap')[name]()
	end
end

return {
	{
		-- Java debugging helpers; only `require`d from the LspAttach handler for jdtls (see lspconfig.lua)
		'mfussenegger/nvim-jdtls',
		lazy = true,
	},

	{
		'mfussenegger/nvim-dap',

		dependencies = {
			-- loaded together with nvim-dap; configured below
			{
				'rcarriga/nvim-dap-ui',
				dependencies = { 'nvim-neotest/nvim-nio' },
			},
			'mfussenegger/nvim-dap-python',
		},

		keys = {
			{ '<F4>', dap('toggle_breakpoint'), desc = 'DAP: Toggle breakpoint' },
			{ '<F5>', dap('continue'), desc = 'DAP: Continue' },
			{ '<F6>', dap('step_into'), desc = 'DAP: Step into' },
			{ '<F7>', dap('step_over'), desc = 'DAP: Step over' },
			{ '<F8>', dap('step_out'), desc = 'DAP: Step out' },
			{ '<F9>', dap('restart_frame'), desc = 'DAP: Restart frame' },
			{ '<F10>', dap('terminate'), desc = 'DAP: Terminate' },
			{ '<F11>', dap('run_to_cursor'), desc = 'DAP: Run to cursor' },
			{
				'<F12>',
				function()
					require('dapui').toggle()
				end,
				desc = 'Toggle debug interface',
			},
		},

		config = function()
			local dap = require('dap')
			local dap_ui = require('dapui')

			-- debug adapter types used in .vscode/launch.json files, mapped to the filetypes they apply to
			local vscode = require('dap.ext.vscode')
			vscode.type_to_filetypes = vim.tbl_extend('force', vscode.type_to_filetypes, {
				lldb = { 'c', 'cpp', 'rust' },
				['pwa-node'] = { 'javascript', 'typescript' },
			})

			-- Rust (also usable for C/C++): CodeLLDB, installed by mason-tool-installer
			dap.adapters.codelldb = {
				type = 'server',
				port = '${port}',
				executable = {
					command = 'codelldb',
					args = { '--port', '${port}' },
				},
			}
			-- launch.json files for CodeLLDB use the type `lldb`
			dap.adapters.lldb = dap.adapters.codelldb

			dap.configurations.rust = {
				{
					name = 'Launch executable',
					type = 'codelldb',
					request = 'launch',
					-- build first (`cargo build`); this prompts for the executable to run
					program = function()
						return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/target/debug/', 'file')
					end,
					cwd = '${workspaceFolder}',
					stopOnEntry = false,
				},
			}

			-- Python: debugpy, run on demand through uv (no separate debugpy install required)
			require('dap-python').setup('uv')

			-- JavaScript/TypeScript: Microsoft's js-debug, installed by mason-tool-installer.
			-- Node strips TypeScript types itself, so `.ts` files can be launched directly.
			dap.adapters['pwa-node'] = {
				type = 'server',
				host = 'localhost',
				port = '${port}',
				executable = {
					command = 'js-debug-adapter',
					args = { '${port}' },
				},
			}

			for _, filetype in ipairs({ 'javascript', 'typescript' }) do
				dap.configurations[filetype] = {
					{
						name = 'Launch file (node)',
						type = 'pwa-node',
						request = 'launch',
						program = '${file}',
						cwd = '${workspaceFolder}',
					},
					{
						name = 'Attach to process',
						type = 'pwa-node',
						request = 'attach',
						processId = require('dap.utils').pick_process,
						cwd = '${workspaceFolder}',
					},
				}
			end

			-- Java: the adapter and its configurations are registered by nvim-jdtls when jdtls attaches (see lspconfig.lua)

			vim.fn.sign_define('DapBreakpoint', { text = '', texthl = '', linehl = '', numhl = '' })
			vim.fn.sign_define('DapBreakpointCondition', { text = '', texthl = '', linehl = '', numhl = '' })
			vim.fn.sign_define('DapBreakpointRejected', { text = '', texthl = '', linehl = '', numhl = '' })
			vim.fn.sign_define('DapLogPoint', { text = '', texthl = '', linehl = '', numhl = '' })

			dap_ui.setup()

			dap.listeners.after.event_initialized['dapui_config'] = function()
				dap_ui.open()
			end

			dap.listeners.after.event_terminated['dapui_config'] = function()
				dap_ui.close()
			end

			dap.listeners.after.event_exited['dapui_config'] = function()
				dap_ui.close()
			end
		end,
	},
}
