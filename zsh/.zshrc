# THINKGG ZSH CONFIG

#FASTFETCH
fastfetch
# HISTORY
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY
setopt HIST_REDUCE_BLANKS

# AUTOCOMPLETION 
autoload -Uz compinit
compinit

# COMMAND CORRECTION 
setopt CORRECT

# Prompt - ThinkGG
PROMPT=' %F{cyan}%f  %F{8}%m%f %F{white}%~%f %(?.%F{8}❯.%F{red}❯)%f '
