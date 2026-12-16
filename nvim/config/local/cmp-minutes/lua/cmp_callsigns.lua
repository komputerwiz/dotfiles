local source = {}

source.new = function(opts)
	return setmetatable({ opts = opts or {}, cache = {} }, { __index = source })
end

-- Use opts.path if given, otherwise <hugo-root>/data/contacts.toml
local function db_path(self, bufnr)
	if self.opts.path then return vim.fs.normalize(self.opts.path) end
	local root = require('hugo_root').find(bufnr)
	if root then return vim.fs.joinpath(root, "data", "contacts.toml") end
end

-- Line-by-line parse; keeps only quoted string values
local function parse(path)
	local members, cur, sub = {}, nil, nil
	for line in io.lines(path) do
		local key, subkey = line:match("^%s*%[([%w_-]+)%.?([%w_-]*)%]%s*$")
		if key then
			cur = members[key] or { id = key, name = {} }
			members[key] = cur
			sub = subkey ~= "" and subkey or nil
		elseif cur then
			local k, v = line:match('^%s*([%w_]+)%s*=%s*"(.-)"')
			if k then
				if sub == nil then
					cur[k] = v
				elseif sub == "name" then
					cur.name[k] = v
				end
			end
		end
	end
	return members
end

-- Re-parse only when the file's mtime changes
local function load(self, path)
	local stat = vim.uv.fs_stat(path)
	if not stat then return nil end
	local c = self.cache[path]
	if c and c.mtime == stat.mtime.sec then return c.members end
	local members = parse(path)
	self.cache[path] = { mtime = stat.mtime.sec, members = members }
	return members
end

function source:is_available()
	return vim.bo.filetype == "markdown"
end

function source:complete(params, callback)
	local path = db_path(self, params.context.bufnr)
	local members = path and load(self, path)
	if not members then return callback() end

	local kind = require("cmp").lsp.CompletionItemKind.Reference
	local items = {}
	for id, m in pairs(members) do
		local doc = {
			("**%s**: %s"):format(m.callsign or id:upper(), m.name.display or "?"),
			"",
			("Grid: `%s`"):format(m.qth or "?"),
			("Member: %s"):format(m.member_type or "?"),
		}
		items[#items + 1] = {
			label = id,
			filterText = id,
			insertText = self.opts.insert == "callsign" and m.callsign or id,
			detail = m.name.display,
			kind = kind,
			documentation = { kind = "markdown", value = table.concat(doc, "\n") },
		}
	end
	callback({ items = items, isIncomplete = false })
end

return source
