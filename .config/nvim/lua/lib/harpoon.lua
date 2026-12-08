local M = {}

function M.repo_key()
	local common = vim.fn.system("git rev-parse --git-common-dir 2>/dev/null"):gsub("%s+$", "")
	if vim.v.shell_error == 0 then
		return vim.fn.fnamemodify(common, ":p:h:h")
	end
	return vim.uv.cwd()
end

function M.add_to_top(path)
	local ok, harpoon = pcall(require, "harpoon")
	if not ok then
		return
	end
	local list = harpoon:list()
	local item = list.config.create_list_item(list.config, vim.fn.fnamemodify(path, ":."))
	local items = { item }
	for i = 1, list._length do
		local v = list.items[i]
		if v and #items < 9 and not list.config.equals(v, item) then
			table.insert(items, v)
		end
	end
	list.items, list._length = items, #items
	vim.cmd("doautocmd User HarpoonChanged")
end

return M
