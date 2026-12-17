# Neovim config

A personal Neovim setup built on [lazy.nvim](https://github.com/folke/lazy.nvim),
with LSP, completion, fuzzy finding, a file tree, and a full Markdown authoring
workflow.

- **Requires:** Neovim ≥ 0.10 (developed on 0.12), `git`, and `node`/`npm`
  (for Markdown tooling). `<C-f>` live-grep also needs
  [ripgrep](https://github.com/BurntSushi/ripgrep): `sudo apt install ripgrep`.
- **Leader key:** `<Space>`

---

## Layout

```
~/.config/nvim/
├── init.lua                 # bootstraps lazy.nvim, sets leader, loads everything
├── lua/
│   ├── vim-options.lua      # core editor options (tabs, indent, leader)
│   └── plugins/             # one file per plugin (auto-imported by lazy)
│       ├── catppuccin.lua   # colorscheme
│       ├── telescope.lua    # fuzzy finder
│       ├── neotree.lua      # file explorer
│       ├── treesitter.lua   # syntax / parsers
│       ├── lsp-config.lua   # mason + LSP servers
│       ├── completions.lua  # nvim-cmp + LuaSnip
│       ├── none-ls.lua      # formatting + linting (prettier, markdownlint, stylua)
│       ├── markdown.lua     # Markdown: preview, rendering, bullets, tables
│       └── csv.lua          # rainbow CSV highlighting
├── ftplugin/
│   └── markdown.lua         # buffer-local Markdown settings, keymaps, format-on-save
└── lazy-lock.json           # pinned plugin versions
```

Any file added under `lua/plugins/` is picked up automatically — it just needs
to `return` a lazy.nvim plugin spec (or a list of specs).

---

## Keymaps

Leader is `<Space>`.

### Global

| Key     | Action                                   |
|---------|------------------------------------------|
| `<C-n>` | Find files (Telescope)                   |
| `<C-f>` | Live grep across project (needs ripgrep) |
| `<C-e>` | Open file tree (Neo-tree) on the left    |
| `<C-r>` | Close file tree                          |
| `<C-g>` | Format current buffer (async, via LSP)   |
| `K`     | LSP hover docs                           |

### Markdown buffers only

| Key           | Action                                        |
|---------------|-----------------------------------------------|
| `<leader>mp`  | Toggle browser live-preview (`:MarkdownPreview`) |
| `<leader>mr`  | Toggle in-editor rendering (`:RenderMarkdown toggle`) |
| `<leader>mt`  | Toggle table mode (`:TableModeToggle`)        |

---

## Markdown workflow

Open any `.md` file and the following are active automatically:

- **In-editor rendering** — [`render-markdown.nvim`](https://github.com/MeanderingProgrammer/render-markdown.nvim)
  styles headings, code blocks, bullets, tables and checkboxes directly in the
  buffer. The raw source is revealed on the line your cursor sits on, so you can
  always edit. Toggle with `<leader>mr`.
- **Browser preview** — [`markdown-preview.nvim`](https://github.com/iamcco/markdown-preview.nvim)
  opens a live-updating preview in your browser. `<leader>mp` or `:MarkdownPreview`.
- **List editing** — [`bullets.vim`](https://github.com/bullets-vim/bullets.vim)
  continues and renumbers lists as you press `Enter`.
- **Tables** — [`vim-table-mode`](https://github.com/dhruvasagar/vim-table-mode)
  auto-aligns GitHub-flavoured tables. Toggle with `<leader>mt`.
- **Format on save** — [`prettier`](https://prettier.io/) runs on `:w`.
- **Linting** — [`markdownlint`](https://github.com/igorshubovych/markdownlint-cli)
  shows inline diagnostics.
- **Editor niceties** — soft word-wrap, spell-check (`en_us`), and markup
  concealing are enabled per-buffer in `ftplugin/markdown.lua`.

### Taming markdownlint

`markdownlint` is strict by default. A relaxed global default lives at
`~/.markdownlint.json` (applies to markdown edited anywhere under your home
directory). To override it for a specific project, drop a `.markdownlint.json`
in that project's root. Current global defaults:

```json
{
  "MD013": false,   // no line-length limit
  "MD033": false,   // allow inline HTML
  "MD041": false    // first line need not be a top-level heading
}
```

---

## Language support (LSP)

Managed by [mason](https://github.com/williamboman/mason.nvim). Servers set up in
`lua/plugins/lsp-config.lua`: **lua_ls**, **rust_analyzer**, **jdtls** (Java).
Install more with `:Mason`.

Formatters / linters are installed via mason and wired through
[none-ls](https://github.com/nvimtools/none-ls.nvim) in `lua/plugins/none-ls.lua`:

- `stylua` — Lua formatting
- `prettier` — Markdown formatting
- `markdownlint` — Markdown linting

Completion is [`nvim-cmp`](https://github.com/hrsh7th/nvim-cmp) with LuaSnip
snippets (`lua/plugins/completions.lua`).

---

## Maintenance

- `:Lazy` — manage plugins (install / update / clean / sync).
- `:Mason` — manage LSP servers, formatters, and linters.
- `:TSUpdate` — update Treesitter parsers.
- `:checkhealth` — diagnose problems.

> **Note on Treesitter:** this config uses the classic Treesitter API
> (`require("nvim-treesitter.configs").setup`), so `nvim-treesitter` is pinned to
> `branch = "master"` in `lua/plugins/treesitter.lua`. Do **not** let it move to
> the `main` branch — that is an incompatible rewrite and will break highlighting
> until the config is migrated.
