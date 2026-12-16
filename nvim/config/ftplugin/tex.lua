vim.opt_local.makeprg = 'latexmk -pdf %'

vim.keymap.set('n', '<LocalLeader>r', '<Cmd>update|make<CR>', { buffer = true, desc = 'Recompile current file' })
