export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"

export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
export ZSH_CONFIG_DIR="$ZDOTDIR/config"

export EDITOR=helix
export VISUAL=$EDITOR

export PNPM_HOME="$XDG_DATA_HOME/pnpm"
typeset -gU path
path=("$PNPM_HOME/bin" "$HOME/.local/bin" "$HOME/bin" $path)
