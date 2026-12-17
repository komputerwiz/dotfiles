#!/usr/bin/env bash

# `Lazy!` (with a bang) blocks until the sync completes; the Lua module blocks on Mason and treesitter updates.
# An error in a `+command` doesn't change Neovim's exit status, so failures are turned into one explicitly.
nvim --headless '+Lazy! sync' \
	"+lua local ok, err = pcall(function() require('config.update')() end) if not ok then io.stderr:write(tostring(err) .. '\n') vim.cmd.cquit(1) end" \
	+qall
