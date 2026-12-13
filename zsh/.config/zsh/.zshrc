source /usr/share/cachyos-zsh-config/cachyos-config.zsh

typeset -a zsh_modules=(env history keybinds aliases functions)
for f in $zsh_modules; do
  [[ -r "$ZSH_CONFIG_DIR/$f.zsh" ]] && source "$ZSH_CONFIG_DIR/$f.zsh"
done
unset f zsh_modules
