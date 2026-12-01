return {
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
	{
		src = "https://github.com/ThePrimeagen/harpoon",
		version = "harpoon2",
		config = function()
			local harpoon = require("harpoon")
			harpoon:setup({
					settings = {
						key = function()
							local common = vim.fn.system("git rev-parse --git-common-dir 2>/dev/null"):gsub("%s+$", "")
							if vim.v.shell_error == 0 then
								return vim.fn.fnamemodify(common, ":p:h:h")
							end
							return vim.uv.cwd()
						end,
					},
				})

			vim.keymap.set("n", "<leader>pa", function()
				harpoon:list():add()
				vim.cmd(":do User HarpoonChanged")
			end, { desc = "Harpoon: Add file" })
			vim.keymap.set("n", "<leader>pv", function()
				harpoon.ui:toggle_quick_menu(harpoon:list())
			end, { desc = "Harpoon: Toggle list" })

			vim.keymap.set("n", "<leader>1", function()
				harpoon:list():select(1)
			end, { desc = "Harpoon: Select 1" })
			vim.keymap.set("n", "<leader>2", function()
				harpoon:list():select(2)
			end, { desc = "Harpoon: Select 2" })
			vim.keymap.set("n", "<leader>3", function()
				harpoon:list():select(3)
			end, { desc = "Harpoon: Select 3" })
			vim.keymap.set("n", "<leader>4", function()
				harpoon:list():select(4)
			end, { desc = "Harpoon: Select 4" })
			vim.keymap.set("n", "<leader>5", function()
				harpoon:list():select(5)
			end, { desc = "Harpoon: Select 5" })
			vim.keymap.set("n", "<leader>6", function()
				harpoon:list():select(6)
			end, { desc = "Harpoon: Select 6" })
			vim.keymap.set("n", "<leader>7", function()
				harpoon:list():select(7)
			end, { desc = "Harpoon: Select 7" })
			vim.keymap.set("n", "<leader>8", function()
				harpoon:list():select(8)
			end, { desc = "Harpoon: Select 8" })
			vim.keymap.set("n", "<leader>9", function()
				harpoon:list():select(9)
			end, { desc = "Harpoon: Select 9" })

			-- Toggle previous & next buffers stored within Harpoon list
			vim.keymap.set("n", "<leader>pp", function()
				harpoon:list():prev()
			end, { desc = "Harpoon: Previous" })
			vim.keymap.set("n", "<leader>pn", function()
				harpoon:list():next()
			end, { desc = "Harpoon: Next" })
		end,
	},
}
