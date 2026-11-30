return {
	{ src = "https://github.com/tpope/vim-surround" },
	{
		src = "https://github.com/windwp/nvim-autopairs",
		event = "InsertEnter",
		config = function()
			require("nvim-autopairs").setup()
		end,
	},
	{
		src = "https://github.com/catgoose/nvim-colorizer.lua",
		config = function()
			require("colorizer").setup({ filetypes = { css = { css = true }, rasi = { rgb_fn = true }, "lua" } })
		end,
	},
	{
		src = "https://github.com/folke/todo-comments.nvim",
		config = function()
			require("todo-comments").setup({ signs = false })
		end,
	},
}
