# Dotfiles

My personal setup for **CachyOS**, managed with **GNU Stow**.

Small and fast, with a consistent **Nord** palette.

## Preview

![Terminal Workflow](assets/terminal.png)

![Editor](assets/editor.png)

![Git](assets/git.png)

## Setup

```sh
git clone git@github.com:AJRego/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
stow -v -t ~ git helix lazygit just zsh fastfetch p10k foot
```

Every top-level directory is a stow package: `fastfetch`, `foot`, `git`, `helix`,
`just`, `lazygit`, `p10k`, `zsh`.

## zsh

`~/.zshenv` only sets the XDG paths and `ZDOTDIR=~/.config/zsh`, so the rest of the
config lives inside `$XDG_CONFIG_HOME`. `~/.config/zsh/.zshrc` loads the distro base
first (`cachyos-zsh-config`: oh-my-zsh, plugins, powerlevel10k) and then the modules
of `config/`:

| Module | Responsibility |
|---|---|
| `env.zsh` | integrations run when the shell opens (fnm, fzf options) |
| `history.zsh` | only the deltas on top of oh-my-zsh |
| `keybinds.zsh` | custom keys |
| `aliases.zsh` | custom aliases |
| `functions.zsh` | custom functions |

To add a module: create `config/<name>.zsh` and add it to the `zsh_modules` array.

## Status

Work in progress: moving from WSL2 (Ubuntu 22.04) to CachyOS. The `just` package
holds the recipes I use day to day.
