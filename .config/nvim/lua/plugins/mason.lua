return {
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
	{
		src = "https://github.com/mason-org/mason.nvim",
		config = function()
			require("mason").setup()
			require("mason-lspconfig").setup()

			vim.api.nvim_create_autocmd({ "VimEnter" }, {
				callback = function()
					require("lib.mason").ensure_installed({
						-- Yaml
						"yamlfmt",
						"yaml-language-server",
						-- Frontend
						"typescript-language-server",
						"prettierd",
						"prettier",
						"html-lsp",
						"css-lsp",
						"json-lsp",
						"css-variables-language-server",
						-- Python
						"python-lsp-server",
						"black",
						"isort",
						-- Rust
						"rust-analyzer",
						-- Protobuf
						"buf",
						-- Lua
						"lua-language-server",
						"stylua",
						-- Go
						"gopls",
						"goimports",
						"gofumpt",
						"golangci-lint-langserver",
                        "golines",
						-- Docker
						"dockerfile-language-server",
						"docker-compose-language-service",
						-- Bash
						"bash-language-server",
						"shfmt",
						-- Terraform / CUE / Jsonnet
						"terraform-ls",
						"terraform",
						"cue",
						"jsonnetfmt",
					})
				end,
			})
		end,
	},
}
