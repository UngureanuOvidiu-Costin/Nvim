-- TreeSitter import
return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'master', -- stable classic API (the `main` branch is an incompatible rewrite)
  build = ':TSUpdate',
  config = function()
    -- TreeSitter setup
    local config = require("nvim-treesitter.configs")
    config.setup({
      auto_install = true,
      ensure_installed = { "markdown", "markdown_inline" },
      highlight = {
        enable = true, 
        disable = { "csv", "tsv" } -- Disable Treesitter for CSV and TSV
      },
      indent = { enable = true }
    })
  end
}

