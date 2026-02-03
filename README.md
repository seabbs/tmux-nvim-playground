# tmux + nvim Playground

A reference and practice environment for tmux and neovim workflows.

## Dependencies

### Required

```bash
# tmux (terminal multiplexer)
brew install tmux

# neovim
brew install neovim

# tmuxinator (session management)
brew install tmuxinator
```

### Recommended

```bash
# R with radian (better REPL)
brew install r
pip install radian

# Julia
brew install juliaup
juliaup add release

# httpgd (R plot viewer)
# In R:
install.packages("httpgd")
```

### Optional

```bash
# fzf (fuzzy finder)
brew install fzf

# zoxide (smart cd)
brew install zoxide

# starship (prompt)
brew install starship
```

## Setup

1. Clone this repo
2. Install dependencies above
3. Copy configs (or use your own):
   - `~/.tmux.conf`
   - `~/.config/nvim/` (LazyVim recommended)
   - `~/.config/tmuxinator/project.yml`

4. Add shell functions to `~/.zshrc` (or source `~/.config/zsh/claude-aliases.zsh`)

## Usage

```bash
# Start full project session (nvim + happy + repl)
proj tmux-nvim-playground

# Start agent-only session (just happy)
agent tmux-nvim-playground

# Auto-detect project from current directory
agent
```

## Session Management

| Command | Description |
|---------|-------------|
| `proj <name>` | Start/attach full project session |
| `agent [name]` | Start/attach agent-only session |
| `agent-to-proj` | Convert agent session to project layout |
| `projects` | List active project sessions |
| `agents` | List active agent sessions |
| `mtmux` | Combined session overview |

## Files

- `REFERENCE.md` - keybinding cheatsheet and exercises
- `test.R` - sample R code for REPL practice

## Key Bindings Summary

### tmux (prefix: Ctrl-b)

| Keys | Action |
|------|--------|
| `Alt-1-9` | Switch window (no prefix) |
| `Alt-h/j/k/l` | Switch pane (no prefix) |
| `Ctrl-b w` | Window picker |
| `Ctrl-b z` | Zoom pane |
| `Ctrl-b \|` | Split vertical |
| `Ctrl-b -` | Split horizontal |

### nvim (leader: Space)

| Keys | Action |
|------|--------|
| `<leader>sc` | Send line to REPL |
| `<leader>sf` | Send file to REPL |
| `<leader>su` | Send to cursor |
| `<leader>rs` | Toggle REPL |

See `REFERENCE.md` for the full list.
