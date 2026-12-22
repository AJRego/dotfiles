# own aliases

alias tr='tree -I ".git|node_modules|dist" -a .'
alias b='cd ..'
alias hx='helix'
alias j='just'
alias lg='lazygit'
alias ff='fastfetch'
alias reload='exec zsh'
alias usage='du -h --max-depth=1 | sort -h'
alias repos='cd $(ghq list -p | fzf)'
