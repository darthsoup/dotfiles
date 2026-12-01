# darthsoup's dotfiles

My personal dotfiles, managed with [chezmoi](https://www.chezmoi.io).

This setup is mainly intended for macOS, but should also work under Linux or Windows (WSL2).

## Installation

On a new machine, one command installs chezmoi, clones the repo and applies it:

```bash
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply darthsoup
```

You are asked once for your git name, git email, a machine profile (`personal` or `work`) and whether to install the Brewfile packages. The answers are stored in `~/.config/chezmoi/chezmoi.toml` and are not part of the repo.

### Migrating from the old symlink setup

The previous installer symlinked files into `$HOME`. Remove those links before the first apply, otherwise chezmoi would write through them:

```bash
rm ~/.curlrc ~/.gitattributes ~/.gitconfig ~/.gitignore ~/.tmux.conf ~/.wgetrc ~/.zprofile ~/.zshrc ~/zsh ~/.config/nvim
rm ~/.vscode/settings.json ~/.vscode/extensions.json ~/.claude/settings.json ~/.claude/CLAUDE.md ~/.claude/commands ~/.claude/skills
chezmoi init --apply darthsoup
```

## Daily workflow

Files in the repo are copies, not symlinks. Edits only reach `$HOME` after an apply.

```bash
chezmoi edit ~/.zshrc     # edit the source file
chezmoi diff              # preview what apply would change
chezmoi apply             # write changes to $HOME
chezmoi re-add            # pull live edits (for example Claude settings or lazy-lock.json) back into the repo
chezmoi cd                # open a shell in the source directory
```

## Layout

The source lives in `home/` (see `.chezmoiroot`). Names follow chezmoi conventions, for example `dot_zshrc` becomes `~/.zshrc` and `dot_config/nvim` becomes `~/.config/nvim`.

Per machine differences are handled with templates and data:

* `.tmpl` files branch on `.chezmoi.os` (macOS or Linux) and on `.profile` (`personal` or `work`).
* `home/.chezmoiignore` skips OS specific files, and skips `~/.claude` and `~/.vscode` when `claude` or `code` is not installed.
* The Brewfile is a template at `home/.chezmoitemplates/Brewfile`. Wrap work only or personal only entries in `{{ if eq .profile "work" }} ... {{ end }}`.
* Packages are installed by `home/.chezmoiscripts/` whenever the Brewfile changes, but only if you answered yes to the package prompt. To change an answer, edit `~/.config/chezmoi/chezmoi.toml`.

## Configuration

### zsh

Znap is cloned by chezmoi as an external. To update Znap and all plugins, run

```bash
znap pull
```

### neovim

Neovim uses [lazy.nvim](https://lazy.folke.io) for plugin management. lazy.nvim bootstraps itself and plugins are installed on the first launch.

To update all plugins, run inside Neovim:

```vim
:Lazy update
```

### git

Name and email come from the chezmoi prompt and are rendered into `~/.gitconfig`. Private overrides can still go into `~/.gitconfig.local`, which is included last and is not tracked.

### Claude Code

Global [Claude Code](https://claude.ai/code) settings live in `home/dot_claude/settings.json` and are applied to `~/.claude/settings.json`. Per machine overrides belong in `~/.claude/settings.local.json`, which is intentionally not tracked.

Custom slash commands (`home/dot_claude/commands/`) and skills (`home/dot_claude/skills/`) are applied to `~/.claude/commands` and `~/.claude/skills`. Skills created directly in `~/.claude/skills` are left alone until you add them with `chezmoi add`.

## License

See the bundled [LICENSE](https://github.com/darthsoup/dotfiles/blob/master/LICENSE.md) file for details.
