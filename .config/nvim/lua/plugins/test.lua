return {
	{
		src = "https://github.com/vim-test/vim-test",
		config = function()
			local helpers = require("lib.test")

			vim.g["test#strategy"] = require("lib.herdr").is_active() and "herdr" or "neovim"
			vim.g["test#go#gotest#options"] = "-v"
			vim.g["test#custom_strategies"] = {
				herdr = helpers.run_in_test_pane,
				dlv_debug = helpers.dlv_debug,
			}

			vim.keymap.set("n", "<leader>t", ":TestNearest<CR>", { desc = "Test: Run nearest" })
			vim.keymap.set("n", "<leader>T", ":TestFile<CR>", { desc = "Test: Run file" })
			vim.keymap.set("n", "<leader><leader>t", helpers.debug_nearest, { desc = "Test: Debug nearest" })
		end,
	},
}
