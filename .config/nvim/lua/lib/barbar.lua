local M = {}

local function unpin_all()
	local state = require("barbar.state")
	for _, buf in ipairs(state.buffers) do
		local data = state.get_buffer_data(buf)
		data.pinned = false
	end
end

function M.buffer_for_mark(mark)
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		local buffer_path = vim.api.nvim_buf_get_name(buf)

		if buffer_path == "" or mark.value == "" then
			goto continue
		end

		local mark_pattern = mark.value:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1")
		if string.match(buffer_path, mark_pattern) then
			return buf
		end

		local buffer_path_pattern = buffer_path:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1")
		if string.match(mark.value, buffer_path_pattern) then
			return buf
		end

		::continue::
	end
end

function M.sync_harpoon_tabs()
	local state = require("barbar.state")
	unpin_all()
	for _, mark in ipairs(require("harpoon"):list().items) do
		local buf = M.buffer_for_mark(mark)
		if buf == nil then
			vim.cmd("badd " .. mark.value)
			buf = M.buffer_for_mark(mark)
		end
		if buf ~= nil then
			state.buffers = vim.tbl_filter(function(b)
				return b ~= buf
			end, state.buffers)
			table.insert(state.buffers, buf)
			state.toggle_pin(buf)
		end
	end
	require("barbar.ui.render").update(true)
end

function M.clear_harpoon()
	local list = require("harpoon"):list()
	local bufs = vim.tbl_map(M.buffer_for_mark, list.items)
	list:clear()
	M.sync_harpoon_tabs()
	for _, buf in pairs(bufs) do
		require("barbar.bbye").bdelete(false, buf)
	end
end

return M
