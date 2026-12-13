# custom keys

bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

bindkey '^[w' kill-region

autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^b^e' edit-command-line
