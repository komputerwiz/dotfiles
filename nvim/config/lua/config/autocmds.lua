local autocmd = vim.api.nvim_create_autocmd

-- briefly highlight yanked (and, on newer Neovim, put) text
local highlight_group = vim.api.nvim_create_augroup('user_op_highlight', { clear = true })

if vim.hl.hl_op then
	autocmd({ 'TextYankPost', 'TextPutPost' }, {
		group = highlight_group,
		callback = function()
			vim.hl.hl_op()
		end,
	})
else
	-- vim.hl.hl_op() was added after vim.hl.on_yank(); fall back on older versions
	autocmd('TextYankPost', {
		group = highlight_group,
		callback = function()
			vim.hl.on_yank()
		end,
	})
end
