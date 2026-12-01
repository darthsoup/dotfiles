# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Personal dotfiles for macOS (also supports Linux/WSL2), managed with **chezmoi**. The source lives in `home/` (`.chezmoiroot`). Files are **copied** (not symlinked) into `$HOME`, so edits in the repo only take effect after `chezmoi apply`.

## Commands

```bash
chezmoi diff                  # preview changes to $HOME
chezmoi apply                 # apply the repo to $HOME (idempotent)
chezmoi re-add                # pull live edits in $HOME back into the repo
chezmoi apply --dry-run -v    # show what would happen without writing
znap pull                     # update Znap and all zsh plugins
:Lazy update                  # update Neovim plugins (inside Neovim)
```

New machine: `sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply darthsoup`.

## Repository Structure

Paths below are relative to `home/`. Chezmoi naming: `dot_` becomes `.`, `.tmpl` is rendered as a template, `empty_` keeps an empty file.

| Source | Target | Purpose |
|--------|--------|---------|
| `dot_zshrc`, `dot_zprofile.tmpl`, `zsh/` | `~/` | Zsh config and plugins |
| `dot_gitconfig.tmpl`, `dot_gitignore`, `empty_dot_gitattributes` | `~/` | Git config |
| `dot_curlrc`, `dot_wgetrc` | `~/` | Tool configs |
| `dot_config/nvim/` | `~/.config/nvim` | Neovim config |
| `dot_config/starship.toml` | `~/.config/starship.toml` | Starship prompt |
| `dot_vscode/` | `~/.vscode/` | VS Code config |
| `dot_claude/` | `~/.claude/` | Claude Code global settings, commands, skills, global instructions |
| `.chezmoitemplates/Brewfile` | not deployed | Homebrew packages, used by the brew bundle script |
| `.chezmoiscripts/` | not deployed | Homebrew install, brew bundle, znap pull |
| `.chezmoiexternal.toml` | `~/.local/share/zsh/znap` | Znap, cloned as a git external |

## Key Conventions

### Adding a dotfile
- Add it under `home/` with chezmoi naming, or run `chezmoi add ~/.file`.
- Use a `.tmpl` suffix only when the file needs OS or profile branching. Files containing literal `{{` must not be templates.
- Empty files need the `empty_` prefix, otherwise chezmoi skips them.

### Per machine differences
- Template data: `.chezmoi.os`, `.chezmoi.arch`, `.profile` (`personal` or `work`), `.name`, `.email`, `.installPackages`. They come from `home/.chezmoi.toml.tmpl` prompts and live in `~/.config/chezmoi/chezmoi.toml`.
- OS specific files are excluded in `home/.chezmoiignore`. Apps that may be missing (`claude`, `code`) are ignored via `lookPath` there.

### Zsh
- Plugins are managed by **Znap** (cloned by `.chezmoiexternal.toml`), declared in `zsh/plugins.zsh.tmpl`.
- `.zshrc` sources `~/zsh/plugins.zsh` first, then `~/zsh/{config,bindings,aliases}.zsh`.
- `zsh/aliases.zsh.tmpl` sources `aliases_osx.zsh` or `aliases_linux.zsh` depending on the OS.

### Neovim
- Plugin manager: **lazy.nvim** (bootstraps itself on first launch).
- Entry point: `dot_config/nvim/init.lua` loads `lua/config/{options,keymaps,lazy}.lua`.
- Each plugin has its own file under `dot_config/nvim/lua/plugins/`.
- `lazy-lock.json` is rewritten by lazy.nvim, so use `chezmoi re-add` after updating plugins.

### Git
- User identity comes from chezmoi data and is rendered into `~/.gitconfig`.
- `~/.gitconfig.local` is still included last for untracked local overrides.

### Brewfile
- Add new CLI tools under the `# CLI` or `# Development` sections with an inline comment explaining the tool.
- Work only or personal only entries go inside `{{ if eq .profile "work" }} ... {{ end }}`.

## Documentation

- Update README.md when adding new features or commands.
