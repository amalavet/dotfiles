return {
	{
		src = "https://github.com/tpope/vim-rhubarb",
		config = function()
			vim.keymap.set("n", "<leader>go", "<cmd>.GBrowse<CR>", { desc = "Git: Open in browser" })
			vim.keymap.set("v", "<leader>go", ":GBrowse<CR>", { desc = "Git: Open in browser" })
		end,
	},
	{
		src = "https://github.com/esmuellert/codediff.nvim",
		config = function()
			require("codediff").setup({
				diff = { layout = "inline", compact = true },
				explorer = { view_mode = "tree", focus_on_select = true },
				keymaps = {
					view = {
						toggle_explorer = false,
						open_in_prev_tab = "<leader>df",
						close_on_open_in_prev_tab = true,
					},
				},
			})
			vim.keymap.set("n", "<leader>df", function()
				if not require("codediff").get_session() then
					return vim.cmd("CodeDiff")
				end
				local buf, pos = vim.api.nvim_get_current_buf(), vim.api.nvim_win_get_cursor(0)
				vim.cmd("tabclose")
				vim.api.nvim_win_set_buf(0, buf)
				vim.api.nvim_win_set_cursor(0, pos)
			end, { desc = "Git: Toggle CodeDiff" })
		end,
	},
}
