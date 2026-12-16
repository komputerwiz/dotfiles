return {
	{
		'lewis6991/gitsigns.nvim',
		event = { 'BufReadPre', 'BufNewFile' },
		opts = {
			on_attach = function(bufnr)
				local gitsigns = require('gitsigns')

				local function map(mode, l, r, opts)
					opts = opts or {}
					opts.buffer = bufnr
					vim.keymap.set(mode, l, r, opts)
				end

				-- Navigation
				map('n', ']c', function()
					if vim.wo.diff then
						vim.cmd.normal({']c', bang = true})
					else
						gitsigns.nav_hunk('next')
					end
				end)

				map('n', '[c', function()
					if vim.wo.diff then
						vim.cmd.normal({'[c', bang = true})
					else
						gitsigns.nav_hunk('prev')
					end
				end)

				-- the lines covered by the current visual selection, in ascending order
				local function visual_range()
					local first, last = vim.fn.line('.'), vim.fn.line('v')
					return { math.min(first, last), math.max(first, last) }
				end

				-- Hunk actions (stage_hunk on an already-staged hunk unstages it)
				map('n', '<Leader>hs', gitsigns.stage_hunk, { desc = 'Hunk: stage/unstage' })
				map('n', '<Leader>hr', gitsigns.reset_hunk, { desc = 'Hunk: reset' })
				map('x', '<Leader>hs', function() gitsigns.stage_hunk(visual_range()) end, { desc = 'Hunk: stage/unstage selected lines' })
				map('x', '<Leader>hr', function() gitsigns.reset_hunk(visual_range()) end, { desc = 'Hunk: reset selected lines' })

				map('n', '<Leader>hS', gitsigns.stage_buffer, { desc = 'Hunk: stage buffer' })
				map('n', '<Leader>hR', gitsigns.reset_buffer, { desc = 'Hunk: reset buffer' })

				map('n', '<Leader>hp', gitsigns.preview_hunk, { desc = 'Hunk: preview' })
				map('n', '<Leader>hb', function() gitsigns.blame_line({ full = true }) end, { desc = 'Hunk: blame line' })
				map('n', '<Leader>hd', gitsigns.diffthis, { desc = 'Hunk: diff against index' })

				map('n', '<Leader>tb', gitsigns.toggle_current_line_blame, { desc = 'Toggle: inline blame' })

				-- Text object: `ih` is the hunk under the cursor (e.g. `dih`, `vih`)
				map({ 'o', 'x' }, 'ih', function() gitsigns.select_hunk() end, { desc = 'Hunk: select' })
			end,
		},
	},
}
