# tmux-nvim-playground

Practice environment for tmux and neovim workflows.

## Session management

```bash
# List all sessions
mtmux              # Combined view
projects           # Project sessions only
agents             # Agent sessions only

# Start sessions
proj <name>        # Full project (nvim + happy + repl)
agent [name]       # Agent only (just happy)
agent <proj> <wt>  # Agent session + worktree

# Convert agent to project
agent-to-proj      # Run from within agent session
```

## Agent worktrees

```bash
# Add worktree window to agent session (works inside or outside tmux)
agent-feat <branch> [base]    # Creates worktree + window with happy

# Clean up
agent-feat-done <branch>      # Kills window + removes worktree
```

## Session cleanup

```bash
# List sessions
tmux ls

# Kill specific session
tmux kill-session -t <name>

# Kill all except current
tmux kill-session -a

# Kill session "0" (unnamed)
tmux kill-session -t 0
```

## Worktree cleanup

```bash
# List worktrees
feat-list

# Clean up feature branch
feat-done <branch>
```

## Keybindings

- `Ctrl-b x` - Kill pane
- `Ctrl-b &` - Kill window
- `Ctrl-b w` - Session/window picker

## Files

- `REFERENCE.md` - Full keybinding reference
- `test.R` - Sample R code for REPL practice

## Configuration source

All config lives in [seabbs/dotfiles](https://github.com/seabbs/dotfiles):

```
dotfiles/
  shell/claude-aliases.zsh   → ~/.config/zsh/claude-aliases.zsh
  tmux/tmux.conf             → ~/.tmux.conf
  tmuxinator/project.yml     → ~/.config/tmuxinator/project.yml
```

**Setup on new machine:**
```bash
gh repo clone seabbs/dotfiles ~/code/dotfiles
ln -sf ~/code/dotfiles/shell/claude-aliases.zsh ~/.config/zsh/claude-aliases.zsh
ln -sf ~/code/dotfiles/tmux/tmux.conf ~/.tmux.conf
mkdir -p ~/.config/tmuxinator
ln -sf ~/code/dotfiles/tmuxinator/project.yml ~/.config/tmuxinator/project.yml
```
