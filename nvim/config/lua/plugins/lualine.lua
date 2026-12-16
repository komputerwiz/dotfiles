return {
	{
		'nvim-lualine/lualine.nvim',
		lazy = false,
		dependencies = {
			'catppuccin',
			'nvim-tree/nvim-web-devicons',
		},
		opts = {
			options = {
				theme = 'catppuccin-nvim',
			},
			sections = {
				lualine_a = {
					{
						'mode',
						fmt = function(str)
							return str:sub(1, 1)
						end,
					},
				},
				lualine_b = {
					'branch',
					'diff',
					'lsp_status',
					'diagnostics',
				},
				lualine_c = {
					{
						'filename',
						path = 1,
					},
				},
				lualine_x = {
					{
						function()
							-- only look at ollama if it's already loaded; requiring it here would defeat its lazy-loading
							local ollama = package.loaded['ollama']
							if not ollama then return '' end

							local status = ollama.status()
							if status == 'IDLE' then
								return "󱙺" -- nf-md-robot-outline
							elseif status == 'WORKING' then
								return "󰚩" -- nf-md-robot
							end
						end,

						cond = function()
							local ollama = package.loaded['ollama']
							return ollama ~= nil and ollama.status ~= nil
						end
					},
				},
			},
		},
	},
}
