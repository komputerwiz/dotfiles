local source = {}

source.new = function()
	return setmetatable({}, { __index = source })
end

-- Find the Hugo site root: look for a Hugo config file first, then fall back to a dir containing `content/`
local function content_dir(bufnr)
	local root = require('hugo_root').find(bufnr) or vim.fs.root(bufnr, "content")
	if not root then return nil end
	local dir = vim.fs.joinpath(root, "content")
	if vim.uv.fs_stat(dir) then return dir end
end

function source:is_available()
	return vim.bo.filetype == "markdown"
end

function source:get_trigger_characters()
	return { '"', "/" }
end

-- Treat the whole path after the quote as one keyword (minus an optional leading "/")
function source:get_keyword_pattern()
	return '[^"/[:space:]][^"[:space:]]*'
end

function source:complete(params, callback)
	local before = params.context.cursor_before_line
	local in_ref = before:match('{{[<%%]%s*relref%s+"[^"]*$')
		or before:match('{{[<%%]%s*ref%s+"[^"]*$')
	if not in_ref then return callback() end

	local dir = content_dir(params.context.bufnr)
	if not dir then return callback() end

	local File = require("cmp").lsp.CompletionItemKind.File
	local items = {}
	for name, type in vim.fs.dir(dir, { depth = 20 }) do
		if type == "file" and name:match("%.md$") then
			items[#items + 1] = { label = name, kind = File }
		end
	end
	callback({ items = items, isIncomplete = false })
end

return source
