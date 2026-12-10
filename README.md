# Neovim Config

A personal, Lua-based Neovim setup built on [lazy.nvim](https://github.com/folke/lazy.nvim).

It is intentionally small and readable: good defaults, a file explorer, fuzzy finding,
git integration, completion, LSP for Lua, Go and Python, and polished input/select prompts.

The leader key is <kbd>Space</kbd>, so `<leader>` below means <kbd>Space</kbd>.

## Requirements

- **Neovim 0.11+** (uses `vim.lsp.config`, `vim.lsp.enable` and `vim.diagnostic.jump`)
- A **Nerd Font** (the UI uses Font Awesome glyphs for file, git and diagnostic icons)
- **git** for gitsigns and plugin management
- **ripgrep** for Telescope live grep
- **make** and a C compiler for `telescope-fzf-native`
- **tree-sitter CLI** (0.26.1+) and a C compiler to build Treesitter parsers
  (`brew install tree-sitter-cli`)
- Language toolchains you want to work with (Go, Python, ...) – LSP servers themselves are installed by Mason

## Structure

```
init.lua                  -- entry point: loads core modules
lua/
  core/
    configs.lua           -- vim options (numbers, indentation, search, UI)
    mappings.lua          -- global keymaps and the leader key
    lazy.lua              -- bootstraps and configures lazy.nvim
  plugins/
    onedark.lua           -- colorscheme (transparent)
    neo-tree.lua          -- file explorer + git/diagnostic icons
    gitsigns.lua          -- git hunks in the sign column
    bufferline.lua        -- buffer tabs at the top
    lualine.lua           -- statusline
    telescope.lua         -- fuzzy finder
    cmp.lua               -- completion engine and sources
    dressing.lua          -- nicer vim.ui.input / vim.ui.select prompts
    treesitter.lua        -- parser install + syntax highlighting
    lsp.lua               -- LSP config, diagnostics and LSP keymaps
    trouble.lua           -- diagnostics / symbols / qflist list views
    mason.lua             -- LSP server installer
lazy-lock.json            -- pinned plugin versions (commit this file)
```

## Plugins

| Plugin | Purpose |
| --- | --- |
| [lazy.nvim](https://github.com/folke/lazy.nvim) | Plugin manager, auto-checks for updates |
| [onedark.nvim](https://github.com/navarasu/onedark.nvim) | Colorscheme, transparent background |
| [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim) | File explorer (`<leader>e`), git status and diagnostics |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Added/changed/deleted markers in the gutter |
| [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) | Buffer tabs, cycled with `<Tab>` / `<S-Tab>` |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Statusline (global statusline enabled) |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy finding files, grep, buffers, help |
| [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) | Completion (LSP, path, buffer, cmdline) |
| [dressing.nvim](https://github.com/stevearc/dressing.nvim) | Floating prompts for `vim.ui.input` / `vim.ui.select` |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Syntax highlighting for Lua, Go, Python, Vim and more |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | LSP setup for `lua_ls`, `gopls`, `ruff`, `basedpyright` |
| [trouble.nvim](https://github.com/folke/trouble.nvim) | Pretty lists for diagnostics, symbols, LSP results, quickfix |
| [mason.nvim](https://github.com/mason-org/mason.nvim) | Installs and manages LSP servers |

## Signs and Icons

A short legend for the symbols you will see, since they are not always obvious.

### Git signs in the gutter (gitsigns)

Shown in the sign column on the left of the buffer. The sign column is always
reserved (`signcolumn = "yes"`), so the layout does not shift when signs appear.

| Sign | Meaning |
| --- | --- |
| `┃` (green) | Added line |
| `┃` (yellow) | Changed line |
| `▁` | Deleted line |
| `▔` | Deleted line at the top of the file |
| `~` | Changed and deleted line |
| `┆` | Untracked file / block |

The same hunks are highlighted with colored line backgrounds. `<leader>hp`
previews the hunk under the cursor, and `:Gitsigns diffthis` opens a diff.

### Git status icons in neo-tree

neo-tree shows per-file git state next to the filename. The glyphs are built
from Nerd Font codepoints in `lua/plugins/neo-tree.lua` (see the comments there
for exact codepoints), so the shapes depend on your font.

| Symbol | Codepoint | Name | Meaning | Color |
| --- | --- | --- | --- | --- |
| `` | `U+F067` | plus | Added / staged new file | green |
| `` | `U+F040` | pencil | Modified | yellow |
| `` | `U+F1F8` | trash | Deleted | red |
| `` | `U+F061` | arrow right | Renamed | yellow |
| `` | `U+F128` | question | Untracked | orange |
| `` | `U+F070` | eye slash | Ignored | gray |
| `` | `U+F111` | circle | Unstaged changes | orange |
| `` | `U+F00C` | check | Staged changes | green |
| `` | `U+F071` | warning | Conflict | orange, bold |

### Diagnostics in neo-tree

LSP errors, warnings, info and hints are shown both in neo-tree and in the
gutter, using the same icons as NeoVim's diagnostic signs:

| Symbol | Codepoint | Name | Meaning |
| --- | --- | --- | --- |
| `` | `U+F057` | times circle | Error |
| `` | `U+F071` | warning | Warning |
| `` | `U+F05A` | info circle | Information |
| `` | `U+F0EB` | lightbulb | Hint |

Diagnostics also show as virtual text at the end of the line, with rounded
floating windows for details.

> If icons look like empty boxes, install a Nerd Font and set it as your
> terminal font.

## Keybindings

All mappings live in `lua/core/mappings.lua`, `lua/plugins/telescope.lua`,
`lua/plugins/lsp.lua`, `lua/plugins/gitsigns.lua`, `lua/plugins/trouble.lua`,
and `lua/plugins/cmp.lua`.

### Editor basics

| Key | Action |
| --- | --- |
| `<leader>w` | Save file |
| `<leader>q` | Quit window |
| `<leader>x` | Close buffer |
| `<Esc>` | Clear search highlighting |
| `jj` (insert mode) | Leave insert mode |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` | Move to left / bottom / top / right window |

Window splits:

- `<leader>|` – split vertically
- `<leader>\` – split horizontally

### Buffers / tabs

| Key | Action |
| --- | --- |
| `<Tab>` | Next buffer |
| `<S-Tab>` | Previous buffer |
| `<leader>x` | Close current buffer |
| `<leader>fb` | Pick a buffer with Telescope |

### File explorer (neo-tree)

| Key | Action |
| --- | --- |
| `<leader>e` | Toggle neo-tree (float, reveals current file) |
| `a` | Add file / directory |
| `d` | Delete |
| `r` | Rename |
| `y` | Copy to clipboard |
| `x` | Cut |
| `p` | Paste |
| `c` | Copy |
| `m` | Move |
| `q` | Close neo-tree |
| `?` | Show all neo-tree mappings |

The single-letter keys are neo-tree defaults and only work inside the tree.
Add, rename and other input prompts open in a floating popup styled like the
dressing prompts: solid dark background, rounded blue border and a bold title.

### Telescope (fuzzy finder)

| Key | Action |
| --- | --- |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep in the project |
| `<leader>fb` | Open buffers |
| `<leader>fh` | Help tags |

### LSP (available while a language server is attached)

| Key | Action |
| --- | --- |
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gr` | Go to references |
| `gi` | Go to implementation |
| `K` | Hover documentation |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action |
| `<leader>f` | Format buffer |
| `[d` / `]d` | Previous / next diagnostic |
| `<leader>td` | Show diagnostic in a float |
| `<leader>ds` | Document symbols |
| `<leader>ws` | Workspace symbols |

### Lists (trouble)

Trouble's own suggested mappings use the `<leader>x` and `<leader>c` prefixes. This
config already uses `<leader>x` to close a buffer and `<leader>ca` for code actions,
so trouble is mapped under `<leader>t` instead (next to the existing `<leader>td`
diagnostic float) to avoid prefix conflicts and key delay.

| Key | Action |
| --- | --- |
| `<leader>tt` | Workspace diagnostics |
| `<leader>tT` | Buffer diagnostics |
| `<leader>ts` | Document symbols |
| `<leader>tl` | LSP definitions / references / implementations |
| `<leader>tq` | Quickfix list |
| `<leader>tQ` | Location list |

Inside a trouble window the plugin's own buffer-local mappings apply, for example
`q` to close, `<CR>` / `o` to jump, `p` to preview, `r` to refresh, `s` to cycle the
severity filter and `?` to show all actions.

### Completion (insert mode)

| Key | Action |
| --- | --- |
| `<C-Space>` | Trigger completion |
| `<C-b>` / `<C-f>` | Scroll documentation up / down |
| `<Tab>` / `<S-Tab>` | Select next / previous item |
| `<CR>` | Confirm selection |
| `<C-e>` | Abort completion |

### Prompts (dressing)

Anything that uses Neovim's `vim.ui.input` / `vim.ui.select` APIs — for example
renaming a symbol, choosing a code action, or answering an LSP prompt — opens in a
centered floating window instead of the command line. When Telescope is available,
dressing uses it as the picker for selection lists.

Popups share a solid dark background with a rounded blue border and a centered
bold title, so they stand out from the transparent editor. The look is defined in
`lua/plugins/onedark.lua` (float and Telescope highlights) and
`lua/plugins/dressing.lua` (window behavior).

### Git (gitsigns)

Available in every buffer with changes (set in `lua/plugins/gitsigns.lua`):

| Key | Action |
| --- | --- |
| `]c` / `[c` | Next / previous hunk |
| `<leader>hs` | Stage hunk (or visual selection) |
| `<leader>hr` | Reset hunk (or visual selection) |
| `<leader>hp` | Preview hunk |
| `<leader>hb` | Blame current line |
| `<leader>hd` | Diff this file against the index |

Other useful commands: `:Gitsigns stage_buffer`, `:Gitsigns reset_buffer` and
`:Gitsigns toggle_deleted`.

## Managing the config

| Command | Action |
| --- | --- |
| `:Lazy` | Plugin manager UI (update, sync, profile) |
| `:Lazy sync` | Install missing plugins and remove unused ones |
| `:Mason` | Install / update LSP servers |
| `:checkhealth` | Diagnose Neovim and plugin issues |

To try this config elsewhere, clone it into your Neovim config directory
(`~/.config/nvim` on macOS/Linux, `%LOCALAPPDATA%\nvim` on Windows) and start
Neovim. lazy.nvim installs itself and all plugins, and `lazy-lock.json` keeps
the plugin versions identical.
