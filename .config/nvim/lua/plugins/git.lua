return {
	{ src = "https://github.com/tpope/vim-fugitive" },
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
			vim.keymap.set("n", "<leader>df", "<cmd>CodeDiff -C .<CR>", { desc = "Git: Review changes" })
			vim.keymap.set("n", "<leader>dc", "<cmd>CodeDiff -C . history<CR>", { desc = "Git: Review commits" })

			require("codediff").setup({
				diff = { layout = "inline", compact = true },
				explorer = { view_mode = "tree", focus_on_select = true, auto_open_on_cursor = true },
				history = { position = "left", view_mode = "tree" },
				keymaps = {
					view = {
						toggle_explorer = false,
						close_on_open_in_prev_tab = true,
					},
					explorer = { restore = false },
					history = { select = "<Plug>(codediff-history-select)" },
				},
			})

			local helpers = require("lib.codediff")
			helpers.compact_history()
			vim.api.nvim_create_autocmd("User", { pattern = "CodeDiffOpen", callback = helpers.esc_to_sidebar_then_quit })
			vim.api.nvim_create_autocmd("User", { pattern = "CodeDiffOpen", callback = helpers.history_preview })
			vim.api.nvim_create_autocmd("User", { pattern = "CodeDiffOpen", callback = helpers.restore_with_enter })
		end,
	},
}
