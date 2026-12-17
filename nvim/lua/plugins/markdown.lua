return {
    -- 1. Browser-based live preview (:MarkdownPreview / :MarkdownPreviewToggle)
    {
        "iamcco/markdown-preview.nvim",
        cmd = { "MarkdownPreview", "MarkdownPreviewStop", "MarkdownPreviewToggle" },
        ft = { "markdown" },
        build = function()
            vim.fn["mkdp#util#install"]()
        end,
        init = function()
            vim.g.mkdp_auto_close = 0 -- keep the preview tab open when you leave the buffer
            vim.g.mkdp_theme = "dark"
        end,
    },

    -- 2. In-editor rendering: headings, code blocks, bullets, tables, checkboxes
    {
        "MeanderingProgrammer/render-markdown.nvim",
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "nvim-tree/nvim-web-devicons",
        },
        ft = { "markdown" },
        opts = {
            -- render in normal/command/terminal modes; raw source shown in insert/visual
            render_modes = { "n", "c", "t" },
            heading = { sign = false },
            code = { sign = false, width = "block", right_pad = 2 },
            checkbox = { enabled = true },
        },
    },

    -- 3a. Auto-continue and renumber markdown lists
    {
        "bullets-vim/bullets.vim",
        ft = { "markdown", "text", "gitcommit", "scratch" },
    },

    -- 3b. Table creation / alignment (:TableModeToggle, <leader>mt)
    {
        "dhruvasagar/vim-table-mode",
        ft = { "markdown" },
        cmd = { "TableModeToggle", "TableModeEnable", "TableModeRealign" },
        init = function()
            vim.g.table_mode_corner = "|" -- GitHub-flavoured markdown tables
        end,
    },
}
