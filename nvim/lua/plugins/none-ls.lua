return {
	"nvimtools/none-ls.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"williamboman/mason.nvim",
		"jay-babu/mason-null-ls.nvim",
	},
	config = function()
		local null_ls = require("null-ls")
		local lspconfig = require("lspconfig")

		-- Auto-install the external tools these sources need
		require("mason-null-ls").setup({
			ensure_installed = { "stylua", "prettier", "markdownlint" },
			automatic_installation = true,
		})

		null_ls.setup({
			sources = {
				null_ls.builtins.formatting.stylua,
				-- Markdown: format with prettier, lint with markdownlint
				null_ls.builtins.formatting.prettier.with({
					filetypes = { "markdown", "markdown.mdx" },
				}),
				null_ls.builtins.diagnostics.markdownlint,
			},
			autostart = true,
			root_dir = lspconfig.util.root_pattern(".stylua.toml", ".git", vim.fn.getcwd()),
		})

		-- Update the keymap to use async formatting
		vim.keymap.set("n", "<C-g>", function()
			print("Keybinding triggered!")
			vim.lsp.buf.format({ async = true })
		end, {})
	end,
}
