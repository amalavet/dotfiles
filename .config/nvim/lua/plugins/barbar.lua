return {
	{
		src = "https://github.com/romgrk/barbar.nvim",
		config = function()
			require("barbar").setup({
				hide = {
					inactive = true,
				},
				icons = {
					pinned = { filename = true, buffer_index = true },
					diagnostics = { { enabled = true } },
				},
			})

			local helpers = require("lib.barbar")
			vim.api.nvim_create_autocmd({ "BufEnter", "BufAdd", "BufLeave", "DirChanged" }, {
				callback = function() vim.schedule(helpers.sync_harpoon_tabs) end,
			})
			vim.api.nvim_create_autocmd("User", {
				pattern = "HarpoonChanged",
				callback = helpers.sync_harpoon_tabs,
			})

			vim.keymap.set("n", "<leader>x", helpers.clear_harpoon, { desc = "Wipe harpoon list and close its buffers" })
		end,
	},
}
