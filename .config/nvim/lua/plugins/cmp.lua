return {
	{
		src = "https://github.com/saghen/blink.cmp",
		version = vim.version.range("1.*"),
		config = function()
			require("blink.cmp").setup({
				keymap = {
					preset = "none",
					["<Down>"] = {
						function(cmp)
							return cmp.select_next({ auto_insert = false })
						end,
						"fallback",
					},
					["<Up>"] = {
						function(cmp)
							return cmp.select_prev({ auto_insert = false })
						end,
						"fallback",
					},
					["<C-n>"] = { "select_next", "show" },
					["<C-p>"] = { "select_prev", "show" },
					["<C-y>"] = { "accept", "fallback" },
					["<C-e>"] = { "cancel", "fallback" },
					["<CR>"] = { "accept", "fallback" },
					["<Left>"] = { "cancel", "fallback" },
				},
				completion = {
					list = {
						selection = {
							preselect = function()
								local item = require("blink.cmp").get_items()[1]
								return item ~= nil and item.preselect == true
							end,
						},
					},
					menu = { draw = { columns = { { "label" }, { "kind_icon" } } } },
					documentation = { auto_show = true, auto_show_delay_ms = 0 },
				},
				snippets = { preset = "luasnip" },
				sources = {
					default = { "lsp", "buffer", "snippets" },
					providers = {
						lsp = { fallbacks = {} },
						buffer = {
							opts = {
								get_bufnrs = function()
									return { vim.api.nvim_get_current_buf() }
								end,
							},
						},
					},
				},
				signature = { enabled = true },
				cmdline = {
					keymap = {
						preset = "none",
						["<Tab>"] = { "select_next", "show" },
						["<C-z>"] = { "select_next", "show" },
						["<S-Tab>"] = { "select_prev", "show" },
						["<C-n>"] = { "select_next", "fallback" },
						["<C-p>"] = { "select_prev", "fallback" },
						["<C-e>"] = { "cancel", "fallback" },
						["<C-y>"] = { "accept", "fallback" },
					},
					sources = function()
						local type = vim.fn.getcmdtype()
						if type == "/" then
							return { "buffer" }
						end
						if type == ":" then
							return { "path", "cmdline" }
						end
						return {}
					end,
					completion = {
						list = { selection = { preselect = false } },
						menu = { auto_show = true },
						ghost_text = { enabled = false },
					},
				},
			})
		end,
	},
}
