return {
	{
		src = "https://github.com/rmarganti/sidekick.nvim",
		version = "herdr",
		config = function()
			require("sidekick").setup({
				nes = { enabled = false },
				cli = {
					mux = {
						enabled = true,
						create = "split",
					},
				},
			})
			local helpers = require("lib.sidekick")
			vim.keymap.set("n", "<leader>ai", helpers.toggle_pi, { desc = "Sidekick Toggle CLI" })
			vim.keymap.set({ "x", "n" }, "<leader>at", function()
				helpers.send_to_pi({ msg = "{this}" })
			end, { desc = "Send This" })
			vim.keymap.set("n", "<leader>af", function()
				helpers.send_to_pi({ msg = "{file}" })
			end, { desc = "Send File" })
			vim.keymap.set("x", "<leader>av", function()
				helpers.send_to_pi({ msg = "{selection}" })
			end, { desc = "Send Visual Selection" })
			vim.keymap.set({ "n", "x" }, "<leader>ap", function()
				require("sidekick.cli").prompt(function(text)
					if text then
						helpers.send_to_pi({ text = text })
					end
				end)
			end, { desc = "Sidekick Select Prompt" })
		end,
	},
}
