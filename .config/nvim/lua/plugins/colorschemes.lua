return {
	{
		src = "https://github.com/folke/tokyonight.nvim",
		config = function()
			require("tokyonight").setup({
				transparent = true,
				on_highlights = function(hl, c)
					hl.NormalNC = { fg = c.fg, bg = "#000000" }
				end,
			})
			vim.cmd("colorscheme tokyonight-night")
		end,
	},
}
