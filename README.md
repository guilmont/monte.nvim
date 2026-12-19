# monte.nvim

A minimal Neovim setup with VS Code-like editing, solid LSP defaults, and custom workflows for Git, Perforce, async command execution, and column alignment.

## Features

- VS Code-like editing keybindings for moving lines and word-wise navigation
- Mason + lspconfig based LSP setup with simple defaults
- Telescope for files, buffers, and grep
- Neo-tree for file browsing
- Custom Git review window with diff, stage toggle, commit, and `lazygit`
- Custom Perforce changelist manager with shelving and depot diffs
- Async `:Run` command runner with parsed output and jump-to-location support
- Column alignment of visual selections by vim regexp via `:Align`
- Carbonfox theme, mini.statusline, and trim-on-save whitespace cleanup

## Prerequisites

- Neovim 0.12+
- Git
- A C compiler (for Treesitter parsers) and `make` (for `telescope-fzf-native`)
- `tree-sitter-cli` 0.26.1+ to build Treesitter parsers. Install it with your package manager (for example `pacman -S tree-sitter-cli` or `brew install tree-sitter-cli`), not npm
- `curl` and `tar` to download Treesitter parsers
- Optional: `ripgrep` for Telescope live grep
- Optional: `p4` for Perforce support
- Optional: `lazygit` for Git TUI integration
- Optional: Nerd Font if you want icons

## Installation

```bash
mv ~/.config/nvim ~/.config/nvim.backup

git clone https://github.com/guilmont/monte.nvim.git ~/.config/nvim

nvim
```

On first launch, `lazy.nvim` bootstraps itself and installs plugins automatically.

## First-time setup

1. Open `nvim`
2. Run `:Mason`
3. Install the language servers you want
4. Run `:LspSetupInstalled` or restart Neovim

## Keybindings

### General

| Mode | Key | Action |
|------|-----|--------|
| - | `Space` | Leader key |
| `n` | `\` | Reveal current file in Neo-tree |
| `n` | `Ctrl+\` | Close Neo-tree |
| `n` | `Ctrl+p` | Find files |
| `n` | `Ctrl+b` | List buffers |
| `n` | `Ctrl+g` | Live grep |
| `n` | `Alt+v` | Blockwise visual mode |
| `n` | `Esc` | Clear search highlights |
| `n` | `<leader>t` | Open terminal in current window |

### Editing

| Mode | Key | Action |
|------|-----|--------|
| `n` `i` `v` | `Alt+j` / `Alt+Down` | Move line/block down |
| `n` `i` `v` | `Alt+k` / `Alt+Up` | Move line/block up |
| `n` `v` `i` | `Alt+Right` | Jump forward by word |
| `n` `v` `i` | `Alt+Left` | Jump backward by word |
| `n` `i` | `Alt+Backspace` | Delete previous word |
| `n` `i` | `Alt+Delete` | Delete next word |

### LSP

| Mode | Key | Action |
|------|-----|--------|
| `n` | `<leader>ld` | Goto definition |
| `n` | `<leader>lD` | Goto declaration |
| `n` | `<leader>lr` | References |
| `n` | `<leader>li` | Goto implementation |
| `n` | `<leader>lh` | Hover |
| `n` | `<leader>ls` | Signature help |
| `n` | `<leader>lR` | Rename |
| `n` | `<leader>la` | Code action |
| `n` | `<leader>lF` | Format buffer |
| `n` | `<leader>lS` | Workspace symbols |
| `n` | `<leader>lwA` | Add workspace folder |
| `n` | `<leader>lwR` | Remove workspace folder |
| `n` | `<leader>lwl` | List workspace folders |
| `n` | `<leader>lx` | Line diagnostics |
| `n` | `<leader>lX` | Restart LSP clients |
| `n` | `<leader>lH` | Toggle inlay hints |
| `n` | `[d` | Previous diagnostic |
| `n` | `]d` | Next diagnostic |

### Completion

| Mode | Key | Action |
|------|-----|--------|
| `i` | `Ctrl+Space` | Trigger completion |
| `i` | `Enter` | Confirm selected completion |


### Git

| Mode | Key | Action |
|------|-----|--------|
| - | `:GitWindow` | Open Git review window |
| - | `:GitDiff` | Diff current file against `HEAD` |
| - | `:GitLazyGit` | Open `lazygit` in repo root |
| `n` | `<leader>gs` | Open Git review window |
| `n` | `<leader>gd` | Diff current file against `HEAD` |
| `n` | `<leader>gg` | Open `lazygit` |

#### Git review window

| Mode | Key | Action |
|------|-----|--------|
| `n` | `Enter` | Open selected file |
| `n` | `d` | Diff selected file |
| `n` | `r` | Revert selected file (an untracked file is deleted, after a y/N prompt) |
| `n` | `s` | Toggle stage / unstage (based on the section the cursor is in) |
| `n` | `a` | Stage all changes |
| `n` | `A` | Unstage all changes |
| `n` | `D` | Discard all staged and unstaged changes and remove untracked files (y/N prompt) |
| `n` | `c` | Commit staged changes |
| `n` | `L` | Open `lazygit` |
| `n` | `q` | Close Git window |

Files are grouped into **Staged**, **Unstaged**, and **Untracked** sections with a colored status badge per file. Untracked directories are expanded to their individual files. `r` and `s` on a renamed file act on both the old and the new path. The window stays on the repository it was opened for, even if the current directory is in another repository; git errors are shown as notifications.

#### Git diff view

| Mode | Key | Action |
|------|-----|--------|
| `n` | `[` | Previous hunk |
| `n` | `]` | Next hunk |
| `n` | `r` | Revert current hunk from `HEAD` |
| `n` | `q` | Close base/original side only |
| `n` | `Q` | Close both diff windows (the file's buffer is kept if it has unsaved changes or was already open) |

### Perforce

| Mode | Key | Action |
|------|-----|--------|
| - | `:P4Window` | Open Perforce changelist window |
| - | `:P4Edit` | Open current file for edit |
| - | `:P4Add` | Add current file |
| - | `:P4Revert` | Revert current file |
| - | `:P4Delete` | Mark current file for delete |
| - | `:P4Rename` | Move/rename current file |
| - | `:P4Diff` | Diff current file |
| `n` | `<leader>ps` | Open Perforce changelist window |
| `n` | `<leader>pe` | Edit current file |
| `n` | `<leader>pa` | Add current file |
| `n` | `<leader>pr` | Revert current file |
| `n` | `<leader>pD` | Delete current file |
| `n` | `<leader>pR` | Move/rename current file |
| `n` | `<leader>pd` | Diff current file |

#### Perforce changelist window

| Mode | Key | Action |
|------|-----|--------|
| `n` | `Enter` | Open file / edit CL description / toggle shelf |
| `n` | `d` | Diff selected file |
| `n` `v` | `r` | Revert file(s), or the whole changelist on its header |
| `n` `v` | `m` | Move file(s) to another changelist |
| `n` `v` | `s` | Shelve file(s), or the whole changelist on its header |
| `n` `v` | `u` | Unshelve file(s), or the whole shelf on its line |
| `n` `v` | `D` | Make file(s) gone (see below), or delete a shelf / changelist |
| `n` `v` | `S` | Sync file(s) |
| `n` `v` | `R` | Resolve file(s) |
| `n` | `n` | New changelist |
| `n` | `q` | Close Perforce window |

Changelists are listed default first, then by number. In visual mode, actions apply to the selected files; a changelist header or shelf line inside the selection stands for all of its files.

`D` on an opened file makes it gone, whatever its state, after a prompt that says what will happen (local changes are discarded):

| Opened as | `D` does |
|-----------|----------|
| edit, integrate | revert, then mark for delete in the same changelist |
| add, branch | revert and remove the local file |
| move/add | undo the move, then mark the original for delete |
| delete, move/delete | nothing (already marked for delete) |

This also works for files in the default changelist. Deleting the default changelist itself isn't allowed.

Other notes: `:P4Add` passes `-f` for file names containing `@#%*`. `:P4Rename` and the merge resolve refuse buffers with unsaved changes. The merge resolve (`R` → Merge) needs `diff3` on `PATH`.

#### Perforce diff view

| Mode | Key | Action |
|------|-----|--------|
| `n` | `[` | Previous hunk |
| `n` | `]` | Next hunk |
| `n` | `r` | Revert current hunk from depot |
| `n` | `q` | Close base/original side only |
| `n` | `Q` | Close both diff windows (the file's buffer is kept if it has unsaved changes or was already open) |

### Command runner

| Mode | Key | Action |
|------|-----|--------|
| - | `:Run <command>` | Run command asynchronously |
| - | `:Run` | Prompt for a command |
| `n` | `<leader>r` | Start `:Run` command entry |

#### Run output window

| Mode | Key | Action |
|------|-----|--------|
| `n` | `Enter` | Open file location under cursor |
| `n` | `[` | Previous parsed location |
| `n` | `]` | Next parsed location |
| `n` | `r` | Re-run last command |
| `n` | `Ctrl+c` | Kill running command |
| `n` | `q` | Close output window (also kills a running command) |

On Unix, commands run in a pty with `PAGER`, `GIT_PAGER` and `MANPAGER` set to `cat`, so `git log` or `man` don't wait for a pager. Locations are recognized when they start a word: `file:line[:col]`, `file(line[,col])`, optionally wrapped in quotes or brackets.

### Alignment

| Mode | Key | Action |
|------|-----|--------|
| - | `:'<,'>Align <pattern>` | Align selected lines by vim regexp |

Aligns the first match of the pattern to the same column across all selected lines. Lines without a match are left untouched. Uses vim regexp syntax. Columns are display columns, so tabs and wide characters line up, and a line where only indentation precedes the match keeps its indentation.

## Project structure

```text
.
├── init.lua
├── lazy-lock.json
├── lua/
│   ├── config/
│   │   ├── autocmds.lua
│   │   ├── keymaps.lua
│   │   └── options.lua
│   ├── custom/
│   │   ├── align.lua
│   │   ├── diffsplit.lua
│   │   ├── git.lua
│   │   ├── perforce.lua
│   │   ├── run.lua
│   │   └── utils.lua
│   └── plugins/
│       ├── colors.lua
│       ├── completion.lua
│       ├── guess-indent.lua
│       ├── lsp.lua
│       ├── neo-tree.lua
│       ├── telescope.lua
│       ├── treesitter.lua
│       └── ui.lua
├── tests/
│   ├── perforce_test.lua
│   └── run_test.lua
└── README.md
```

## Plugins

- [lazy.nvim](https://github.com/folke/lazy.nvim)
- [nightfox.nvim](https://github.com/EdenEast/nightfox.nvim)
- [mini.nvim](https://github.com/echasnovski/mini.nvim)
- [guess-indent.nvim](https://github.com/NMAC427/guess-indent.nvim)
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- [mason.nvim](https://github.com/mason-org/mason.nvim)
- [mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim)
- [nvim-cmp](https://github.com/hrsh7th/nvim-cmp)
- [LuaSnip](https://github.com/L3MON4D3/LuaSnip)
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- [telescope-fzf-native.nvim](https://github.com/nvim-telescope/telescope-fzf-native.nvim)
- [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim)

Git, Perforce, diff handling, and the command runner are implemented in the `lua/custom/` modules rather than through an extra plugin.

## Configuration notes

### LSP

Install servers through `:Mason`. This config auto-wires Mason-installed servers on startup.

If you want server-specific tweaks, edit [lua/plugins/lsp.lua](lua/plugins/lsp.lua).

### Theme

The theme is configured in [lua/plugins/colors.lua](lua/plugins/colors.lua). Change `carbonfox` there if you want a different Nightfox variant.

## Troubleshooting

### LSP

- Check `:LspInfo`
- Check `:LspLog`
- After installing servers in Mason, run `:LspSetupInstalled` or restart Neovim

### Telescope grep

- Install `ripgrep`
- Make sure you are inside the project you expect to search

### Perforce

- Verify `p4` is installed
- Check `p4 info`
- Check `p4 login -s`
- Verify `P4PORT`, `P4CLIENT`, and `P4USER`

### Treesitter

- Run `:checkhealth nvim-treesitter` to check the `tree-sitter` CLI, the C compiler, and installed parsers
- If parsers fail with `ENOENT ... 'tree-sitter'`, install `tree-sitter-cli`, then run `:TSUpdate`
- This config uses the `main` branch of nvim-treesitter. Parsers for other languages are installed automatically the first time you open a file of that type

### Git / lazygit

- Verify Git root detection with `git rev-parse --show-toplevel`
- Verify `lazygit` is installed if you want the TUI launcher

## Notes

- Leader key is `Space`
- Completion is manual
- Trailing whitespace and final blank lines are trimmed on save
- Indentation defaults to 4 spaces and is refined per file by `guess-indent.nvim`
- Git and Perforce are both supported through separate custom workflows

## Tests

Headless regression tests for the custom modules live in `tests/`. Run them from the repo root:

```bash
nvim --headless -u NONE -l tests/run_test.lua
nvim --headless -u NONE -l tests/perforce_test.lua
```

Each script exits non-zero if a test fails. They need a POSIX shell. The Perforce tests use a fake `p4`, so no server is required.

## License

MIT
