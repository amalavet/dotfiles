return {
	{
		src = "https://github.com/folke/snacks.nvim",
		config = function()
			require("snacks").setup({
				picker = {
					actions = {
						sidekick_send = function(...)
							return require("sidekick.cli.picker.snacks").send(...)
						end,
					},
					win = {
						input = {
							keys = {
								["<a-a>"] = {
									"sidekick_send",
									mode = { "n", "i" },
								},
							},
						},
					},
				},
			})

			local helpers = require("lib.scooter")
			_G.EditLineFromScooter = helpers.edit_line
			vim.keymap.set("n", "<leader>fl", helpers.open, { desc = "Open " })
			vim.keymap.set("v", "<leader>fv", helpers.open_with_selection, { desc = "Search selected text in " })
		end,
	},
}
