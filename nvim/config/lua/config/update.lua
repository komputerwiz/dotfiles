-- Headless updater for Mason packages and treesitter parsers.
--
-- Invoked from `nvim/update.sh` (not loaded during normal startup). Everything here must block, because `+qall` would
-- otherwise quit Neovim while the asynchronous installs are still running.

local TIMEOUT_MS = 10 * 60 * 1000

local function say(message)
	io.stdout:write(message .. '\n')
	io.stdout:flush()
end

-- upgrade every installed Mason package; returns the number of failures
local function update_mason()
	local registry = require('mason-registry')

	local refreshed = false
	registry.refresh(function()
		refreshed = true
	end)
	vim.wait(TIMEOUT_MS, function()
		return refreshed
	end, 100)

	local pending = 0
	local failures = 0

	for _, package in ipairs(registry.get_installed_packages()) do
		local installed = package:get_installed_version()
		local latest = package:get_latest_version()

		if installed ~= latest and not package:is_installing() then
			pending = pending + 1
			say(('mason: %s %s -> %s'):format(package.name, installed or '?', latest or '?'))

			package:install({ version = latest }, function(success, err)
				pending = pending - 1
				if not success then
					failures = failures + 1
					say(('mason: %s failed: %s'):format(package.name, tostring(err)))
				end
			end)
		end
	end

	local finished = vim.wait(TIMEOUT_MS, function()
		return pending == 0
	end, 200)
	if not finished then
		say(('mason: timed out with %d package(s) still installing'):format(pending))
		failures = failures + pending
	end

	return failures
end

-- update treesitter parsers (main-branch API); returns the number of failures
local function update_treesitter()
	local ok, err = pcall(function()
		require('nvim-treesitter').update():wait(TIMEOUT_MS)
	end)
	if not ok then
		say('treesitter: update failed: ' .. tostring(err))
		return 1
	end
	return 0
end

return function()
	local failures = update_mason() + update_treesitter()

	if failures > 0 then
		say(('%d update step(s) failed'):format(failures))
		vim.cmd.cquit(1)
	end
end
