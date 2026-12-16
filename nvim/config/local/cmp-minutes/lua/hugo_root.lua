local M = {}

local function is_marker(name, path)
	if name:match("^hugo%.[tyj]") or name:match("^config%.[tyj]") then
		return true
	end
	-- config/ directory layout: config/_default/ exists
	return name == "config"
		and vim.uv.fs_stat(vim.fs.joinpath(path, name, "_default")) ~= nil
end

function M.find(bufnr)
	return vim.fs.root(bufnr, is_marker)
end

return M
