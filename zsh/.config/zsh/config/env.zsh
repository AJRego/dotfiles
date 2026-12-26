# shell-time integrations (fnm, fzf colors)

if (( $+commands[fnm] )); then
  eval "$(fnm env --use-on-cd --shell zsh)"
fi

# fzf colors come from the noctalia template (regenerated on theme change)
[[ -r ~/.config/fzf/themes/noctalia.sh ]] && source ~/.config/fzf/themes/noctalia.sh
