return {
	{
		src = "https://github.com/romgrk/barbar.nvim",
		config = function()
			local barbar = require("barbar")
			local state = require("barbar.state")
			local render = require("barbar.ui.render")
			local harpoon = require("harpoon")

			barbar.setup({
				hide = {
					inactive = true,
				},
				icons = {
					pinned = { filename = true, buffer_index = true },
					diagnostics = { { enabled = true } },
				},
			})

			local function unpin_all()
				for _, buf in ipairs(state.buffers) do
					local data = state.get_buffer_data(buf)
					data.pinned = false
				end
			end

			local function get_buffer_by_mark(mark)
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

			local function refresh_all_harpoon_tabs()
				local list = harpoon:list()
				unpin_all()
				for _, mark in ipairs(list.items) do
					local buf = get_buffer_by_mark(mark)
					if buf == nil then
						vim.cmd("badd " .. mark.value)
						buf = get_buffer_by_mark(mark)
					end
					if buf ~= nil then
						state.buffers = vim.tbl_filter(function(b) return b ~= buf end, state.buffers)
						table.insert(state.buffers, buf)
						state.toggle_pin(buf)
					end
				end
				render.update(true)
			end

			vim.api.nvim_create_autocmd({ "BufEnter", "BufAdd", "BufLeave" }, {
				callback = function() vim.schedule(refresh_all_harpoon_tabs) end,
			})
			vim.api.nvim_create_autocmd("User", {
				pattern = "HarpoonChanged",
				callback = refresh_all_harpoon_tabs,
			})

			vim.keymap.set("n", "<leader>x", function()
				local list = harpoon:list()
				local bufs = vim.tbl_map(get_buffer_by_mark, list.items)
				list:clear()
				refresh_all_harpoon_tabs()
				for _, buf in pairs(bufs) do
					require("barbar.bbye").bdelete(false, buf)
				end
			end, { desc = "Wipe harpoon list and close its buffers" })
		end,
	},
}
