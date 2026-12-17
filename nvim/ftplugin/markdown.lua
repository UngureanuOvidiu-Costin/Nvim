-- Buffer-local settings for markdown files.
-- (Lives in ftplugin/ so it is applied automatically to every markdown buffer.)

local o = vim.opt_local

o.wrap = true -- soft-wrap long lines
o.linebreak = true -- wrap at word boundaries, not mid-word
o.breakindent = true -- keep wrapped lines visually indented
o.spell = true -- spell checking
o.spelllang = "en_us"
o.conceallevel = 2 -- let render-markdown hide markup (**, [], etc.)
o.textwidth = 0 -- don't hard-wrap while typing

-- Buffer-local keymaps
local function map(lhs, rhs, desc)
	vim.keymap.set("n", lhs, rhs, { buffer = true, silent = true, desc = desc })
end

map("<leader>mp", "<cmd>MarkdownPreviewToggle<cr>", "Markdown: toggle browser preview")
map("<leader>mr", "<cmd>RenderMarkdown toggle<cr>", "Markdown: toggle in-editor render")
map("<leader>mt", "<cmd>TableModeToggle<cr>", "Markdown: toggle table mode")

-- Format with prettier (via none-ls) on save
vim.api.nvim_create_autocmd("BufWritePre", {
	buffer = 0,
	callback = function()
		vim.lsp.buf.format({ async = false })
	end,
})
