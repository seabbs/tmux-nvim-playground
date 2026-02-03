# tmux + nvim Workflow Reference

A playground for practising tmux and neovim commands.

## tmux Basics

### Sessions

| Command | Action |
|---------|--------|
| `tmux` | Start new session |
| `tmux new -s name` | Start named session |
| `tmux ls` | List sessions |
| `tmux attach -t name` | Attach to session |
| `tmux kill-session -t name` | Kill session |

### Prefix Key

All tmux commands start with the prefix key: `Ctrl-b`

### Navigation (with prefix)

| Keys | Action |
|------|--------|
| `Ctrl-b w` | Visual window/session picker |
| `Ctrl-b s` | Session picker |
| `Ctrl-b n` | Next window |
| `Ctrl-b p` | Previous window |
| `Ctrl-b 0-9` | Go to window by number |
| `Ctrl-b h/j/k/l` | Navigate panes (vim-style) |
| `Ctrl-b (` | Previous session |
| `Ctrl-b )` | Next session |

### Navigation (no prefix)

| Keys | Action |
|------|--------|
| `Alt-1` to `Alt-9` | Jump to window by number |
| `Alt-h/j/k/l` | Switch panes |

### Pane Management

| Keys | Action |
|------|--------|
| `Ctrl-b \|` | Split vertically |
| `Ctrl-b -` | Split horizontally |
| `Ctrl-b z` | Zoom/unzoom pane |
| `Ctrl-b x` | Kill pane |
| `Ctrl-b !` | Break pane to window |
| `Ctrl-b D` | Create dev layout (nvim \| happy / repl) |
| `Ctrl-b H/J/K/L` | Resize panes |

### Windows

| Keys | Action |
|------|--------|
| `Ctrl-b c` | Create window |
| `Ctrl-b &` | Kill window |
| `Ctrl-b ,` | Rename window |
| `Ctrl-b .` | Move window |

### Copy Mode

| Keys | Action |
|------|--------|
| `Ctrl-b [` | Enter copy mode |
| `q` | Exit copy mode |
| `v` | Start selection |
| `y` | Copy selection |
| `/` | Search forward |
| `?` | Search backward |
| `n` | Next search match |
| `N` | Previous search match |

### Other

| Keys | Action |
|------|--------|
| `Ctrl-b r` | Reload config |
| `Ctrl-b d` | Detach from session |
| `Ctrl-b ?` | List all bindings |
| `Ctrl-b :` | Command prompt |

---

## nvim Basics

### Modes

| Key | Mode |
|-----|------|
| `Esc` | Normal mode |
| `i` | Insert mode (before cursor) |
| `a` | Insert mode (after cursor) |
| `o` | Insert mode (new line below) |
| `O` | Insert mode (new line above) |
| `v` | Visual mode |
| `V` | Visual line mode |
| `Ctrl-v` | Visual block mode |
| `:` | Command mode |

### Movement

| Keys | Action |
|------|--------|
| `h/j/k/l` | Left/down/up/right |
| `w` | Next word |
| `b` | Previous word |
| `e` | End of word |
| `0` | Start of line |
| `$` | End of line |
| `^` | First non-blank |
| `gg` | Start of file |
| `G` | End of file |
| `{` / `}` | Previous/next paragraph |
| `Ctrl-d` | Half page down |
| `Ctrl-u` | Half page up |
| `%` | Matching bracket |

### Editing

| Keys | Action |
|------|--------|
| `x` | Delete character |
| `dd` | Delete line |
| `yy` | Yank (copy) line |
| `p` | Paste after |
| `P` | Paste before |
| `u` | Undo |
| `Ctrl-r` | Redo |
| `.` | Repeat last change |
| `ciw` | Change inner word |
| `di"` | Delete inside quotes |
| `>` / `<` | Indent/unindent |

### Search

| Keys | Action |
|------|--------|
| `/pattern` | Search forward |
| `?pattern` | Search backward |
| `n` | Next match |
| `N` | Previous match |
| `*` | Search word under cursor |
| `:noh` | Clear highlight |

### Files

| Keys | Action |
|------|--------|
| `:w` | Save |
| `:q` | Quit |
| `:wq` or `ZZ` | Save and quit |
| `:q!` | Quit without saving |
| `:e file` | Edit file |
| `:e!` | Reload file |

---

## LazyVim Specifics

### Leader Key

Leader is `Space`. Many commands start with `<leader>`.

### Common LazyVim Bindings

| Keys | Action |
|------|--------|
| `<leader><leader>` | Find files |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>e` | File explorer |
| `<leader>gg` | Lazygit |
| `<leader>xx` | Trouble diagnostics |
| `<leader>ca` | Code actions |
| `<leader>cr` | Rename |
| `K` | Hover docs |
| `gd` | Go to definition |
| `gr` | Go to references |

---

## REPL Integration (iron.nvim)

### REPL Management

| Keys | Action |
|------|--------|
| `<leader>rs` | Toggle REPL |
| `<leader>rr` | Restart REPL |
| `<leader>rf` | Focus REPL |
| `<leader>rh` | Hide REPL |
| `<leader>rj` | Start Julia REPL |
| `<leader>rR` | Start R REPL |
| `<leader>rp` | Start Python REPL |

### Sending Code

| Keys | Action |
|------|--------|
| `<leader>sc` | Send line / selection |
| `<leader>sf` | Send entire file |
| `<leader>su` | Send from start to cursor |
| `<leader>sp` | Send paragraph |
| `<leader>sm` | Send function |
| `<leader>sb` | Send code block (Quarto) |
| `<leader>sa` | Send all blocks (Quarto) |

---

## Workflow Functions

### `proj <name>`

Start or attach to a project session.

```bash
proj epinowcast
```

### `feat <branch> [base]`

Create feature worktree and window.

```bash
feat new-model          # from main
feat bugfix develop     # from develop
```

### `feat-done <branch>`

Clean up feature worktree and window.

```bash
feat-done new-model
```

### `feat-list`

List all worktrees.

### `agent [name]`

Start or attach to an agent-only session (just happy).

```bash
agent epinowcast      # Named project
agent                 # Auto-detect from git/directory
```

### `agent-to-proj`

Convert current agent session to full project layout.
Run from within an agent session to add nvim and repl panes.

### `projects`

List active project sessions (non-agent).

### `agents`

List active agent sessions.

### `mtmux [filter]`

Combined session overview.

```bash
mtmux           # Show all sessions
mtmux projects  # Show projects only
mtmux agents    # Show agents only
```

---

## Practice Exercises

### tmux

1. Create a new session: `tmux new -s practice`
2. Split horizontally: `Ctrl-b -`
3. Split vertically: `Ctrl-b |`
4. Navigate between panes: `Alt-h/j/k/l`
5. Zoom a pane: `Ctrl-b z`
6. Create a new window: `Ctrl-b c`
7. Switch windows: `Alt-1`, `Alt-2`
8. Use the window picker: `Ctrl-b w`
9. Detach: `Ctrl-b d`
10. Reattach: `tmux attach -t practice`

### nvim

1. Open a file: `nvim test.txt`
2. Enter insert mode: `i`
3. Type some text, then `Esc`
4. Move around: `hjkl`, `w`, `b`
5. Delete a word: `dw`
6. Undo: `u`
7. Yank a line: `yy`
8. Paste: `p`
9. Search: `/word`
10. Save and quit: `:wq`

### Combined Workflow

1. Start project: `proj tmux-nvim-playground`
2. Edit in nvim (left pane)
3. Switch to happy pane: `Alt-l`
4. Switch to REPL pane: `Alt-j`
5. Back to nvim: `Alt-h`
6. Zoom nvim: `Ctrl-b z`
7. Unzoom: `Ctrl-b z`
