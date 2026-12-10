# Neovim Config

A personal, Lua-based Neovim setup built on [lazy.nvim](https://github.com/folke/lazy.nvim).

It is intentionally small and readable: good defaults, a start screen, a file explorer, fuzzy finding,
git integration, completion, LSP for Lua, Go and Python, automatic formatting on save,
and polished input/select prompts.

The leader key is <kbd>Space</kbd>, so `<leader>` below means <kbd>Space</kbd>.

## Requirements

- **Neovim 0.11+** (uses `vim.lsp.config`, `vim.lsp.enable` and `vim.diagnostic.jump`)
- A **Nerd Font** (the UI uses Font Awesome glyphs for file, git and diagnostic icons)
- **git** for gitsigns and plugin management
- **ripgrep** for Telescope live grep
- **make** and a C compiler for `telescope-fzf-native`
- **tree-sitter CLI** (0.26.1+) and a C compiler to build Treesitter parsers
  (`brew install tree-sitter-cli`)
- Language toolchains you want to work with (Go, Python, ...) – LSP servers and formatter CLIs are installed by Mason
- **Node.js + npm** (Mason installs `prettier` from npm) and the **Go toolchain** (Mason builds `gofumpt` with `go install`)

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
    snacks.lua            -- start/dashboard screen
    telescope.lua         -- fuzzy finder
    cmp.lua               -- completion engine and sources
    dressing.lua          -- nicer vim.ui.input / vim.ui.select prompts
    treesitter.lua        -- parser install + syntax highlighting
    lsp.lua               -- LSP config, diagnostics and LSP keymaps
    conform.lua           -- formatting: formatters, format-on-save, <leader>f
    trouble.lua           -- diagnostics / symbols / qflist list views
    mason.lua             -- LSP server and formatter installer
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
| [snacks.nvim](https://github.com/folke/snacks.nvim) | Start/dashboard screen with quick actions, recent files and projects |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy finding files, grep, buffers, help |
| [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) | Completion (LSP, path, buffer, cmdline) |
| [dressing.nvim](https://github.com/stevearc/dressing.nvim) | Floating prompts for `vim.ui.input` / `vim.ui.select` |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Syntax highlighting for Lua, Go, Python, Vim and more |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | LSP setup for `lua_ls`, `gopls`, `ruff`, `basedpyright` |
| [conform.nvim](https://github.com/stevearc/conform.nvim) | Formatting: format-on-save, `<leader>f`, per-filetype formatters |
| [trouble.nvim](https://github.com/folke/trouble.nvim) | Pretty lists for diagnostics, symbols, LSP results, quickfix |
| [mason.nvim](https://github.com/mason-org/mason.nvim) | Installs and manages LSP servers and formatter CLIs |

## Formatting

Formatting is handled by [conform.nvim](https://github.com/stevearc/conform.nvim),
which is the single entry point for both format-on-save and `<leader>f`. The
language servers keep doing everything else: `basedpyright` and `gopls` for
types, navigation and diagnostics, `ruff` for linting and import fixes. Conform
runs with `lsp_format = "never"`, so an LSP formatter never runs alongside it –
each save is formatted exactly once.

### Why conform.nvim

Some formatters are not language servers (`prettier`, `gofumpt`), and even the
ones that are (`ruff`, `gopls`) are easier to control through one manager.
Conform keeps the mapping, the save hook and the filetype table in one place,
applies formatting as a minimal diff (extmarks, folds and the viewport survive)
and can report exactly what will run with `:ConformInfo`.

### LSP formatting vs external formatting

- **LSP formatting** (`vim.lsp.buf.format`) asks an attached server to rewrite
  the buffer. Ruff and gopls can both do it, but then there is no central list
  of which tool owns which filetype, and it conflicts with an external save hook.
- **External formatting** (conform) runs a CLI such as `ruff format`, `gofumpt`
  or `prettier` on the buffer contents, then applies the result. It is
  language-agnostic and works even when no LSP is attached (HTML, CSS, JSON, ...).

This config uses external formatting only. LSP servers stay enabled for
diagnostics, completion, rename, code actions and navigation.

### Formatters by filetype

| Filetype | Formatter | Installed by |
| --- | --- | --- |
| Python | `ruff_format` (`ruff format`) | Mason (the same `ruff` used as an LSP) |
| Go | `gofumpt` | Mason (built with the Go toolchain) |
| JavaScript, TypeScript | `prettier` | Mason (npm) |
| JavaScript React, TypeScript React | `prettier` | Mason (npm) |
| HTML, CSS, SCSS | `prettier` | Mason (npm) |
| JSON, YAML, Markdown | `prettier` | Mason (npm) |

YAML includes Ansible files: conform matches the `yaml.ansible` filetype by its
`yaml` part, so playbooks are formatted with prettier too. Filetypes without an
entry (Lua, Vimscript, buffers without a filetype, ...) are never formatted.

### Format on save

Conform registers a synchronous `BufWritePre` autocommand. On save it:

1. Skips non-normal buffers (`buftype` set) and filetypes without a formatter.
2. Runs the configured formatter with a 1 second timeout, so a hung tool cannot
   block saving forever.
3. Applies the result and reports failures through `vim.notify` instead of
   silently discarding them.

Because `lsp_format = "never"` is set, no LSP formatting runs during the same
save.

### Manual formatting

`<leader>f` (<kbd>Space</kbd> then <kbd>f</kbd>) formats the current buffer
without writing it, using the same formatter table. It is a global mapping, so
it also works in buffers where no language server is attached. Save afterwards
(`<leader>w` or `:w`) to persist the result.

### Dependencies and Mason

`ruff` is already installed by Mason and serves as both LSP and formatter, so it
is not duplicated. `prettier` and `gofumpt` are the only extra tools:

| Tool | Mason package | Build requirement |
| --- | --- | --- |
| `prettier` | `prettier` | Node.js + npm |
| `gofumpt` | `gofumpt` | Go toolchain |

`mason.nvim` v2 has no `ensure_installed` setting, and `mason-lspconfig` only
installs language servers. The formatter packages are therefore installed
through Mason's registry API in `lua/plugins/mason.lua` on the first interactive
start, and can be managed afterwards from `:Mason`. To install or reinstall them
manually:

```
:MasonInstall prettier gofumpt
```

Mason puts its shims in `~/.local/share/nvim/mason/bin` and prepends that
directory to Neovim's `PATH`, so conform (and `:ConformInfo`) find the tools
without shell configuration. Running the tools in an external shell
(`ruff format .`, `prettier --write .`) requires a separate installation; this
config does not add duplicate copies for that.

### Project-level configuration

Conform passes the buffer's filename to each tool, so the usual project files
are respected:

- **Ruff**: `pyproject.toml`, `ruff.toml` or `.ruff.toml` (line length, quote
  style, target version, excludes). `--force-exclude` is used, so files excluded
  by the project are not formatted.
- **Prettier**: `.prettierrc*`, `prettier.config.*` or a `"prettier"` key in
  `package.json`, resolved from the file being formatted. A project-local
  `node_modules/.bin/prettier` is preferred over Mason's copy, so the project's
  pinned prettier version wins.
- **gofumpt**: has no configuration file; it is intentionally stricter than
  `gofmt` and not configurable.

### Troubleshooting

- `:ConformInfo` lists the formatters for the current buffer, whether they are
  ready, their full path and the log file location. `ready` means the command
  was found; a formatter whose command is missing is reported as unavailable.
- `:ConformInfo` also shows `LSP: <server>` for servers that can format. That is
  informational only – conform does not use them because `lsp_format = "never"`.
- If a save reports "Formatters unavailable", the tool is not on Neovim's
  `PATH`: check `:Mason` and reinstall the package.
- Formatter errors (ruff parse errors, prettier config errors, a file excluded
  by the project) appear as notifications; `:messages` keeps the full text and
  the conform log is at `~/.local/state/nvim/conform.log`.
- `:checkhealth mason` verifies Mason's providers (npm, Go) when an install
  fails.
- The first prettier save can be slower while node starts; later saves reuse the
  process cache.

### Verifying the setup

- `:ConformInfo` – per-buffer formatter list, availability and command paths.
- `:lua =require("conform").list_formatters(0)` – structured output for the
  current buffer (name, command, `available`).
- Format a scratch file and run `:w`: the buffer changes on save, and a second
  `:w` produces no further change.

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
`lua/plugins/lsp.lua`, `lua/plugins/conform.lua`, `lua/plugins/gitsigns.lua`,
`lua/plugins/trouble.lua`, and `lua/plugins/cmp.lua`.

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
| `[d` / `]d` | Previous / next diagnostic |
| `<leader>td` | Show diagnostic in a float |
| `<leader>ds` | Document symbols |
| `<leader>ws` | Workspace symbols |

### Formatting

| Key | Action |
| --- | --- |
| `<leader>f` | Format the current buffer with conform (works without an LSP) |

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
| `:Mason` | Install / update LSP servers and formatter CLIs |
| `:ConformInfo` | Show formatters for the current buffer and the log path |
| `:checkhealth` | Diagnose Neovim and plugin issues |

To try this config elsewhere, clone it into your Neovim config directory
(`~/.config/nvim` on macOS/Linux, `%LOCALAPPDATA%\nvim` on Windows) and start
Neovim. lazy.nvim installs itself and all plugins, and `lazy-lock.json` keeps
the plugin versions identical.
