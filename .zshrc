# Set up the prompt

#autoload -Uz promptinit
#promptinit
#prompt fire red magenta blue white white white

setopt histignorealldups sharehistory histignorespace
typeset -U path

#export TZ="Europe/Prague"

# Use emacs keybindings even if our EDITOR is set to vi
bindkey -e

# Keep 100000 lines of history within the shell and save it to ~/.zsh_history:
HISTSIZE=100000
SAVEHIST=100000
HISTFILE=~/.zsh_history

# Use modern completion system
autoload -Uz compinit
compinit

# Bash-like navigation
autoload -U select-word-style
select-word-style bash

zstyle ':completion:*' auto-description 'specify: %d'
zstyle ':completion:*' completer _expand _complete _correct _approximate
zstyle ':completion:*' format 'Completing %d'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' menu select=2
eval "$(dircolors -b)"
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' matcher-list '' 'm:{a-z}={A-Z}' 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=* l:|=*'
zstyle ':completion:*' menu select=long
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle ':completion:*' use-compctl false
zstyle ':completion:*' verbose true

zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'


source $ZDOTDIR/etc/zsh_aliases
source $ZDOTDIR/zsh-prompts/prompt1
source $ZDOTDIR/etc/zsh_highlighting
source $ZDOTDIR/etc/functions.sh

# Plugins
source $ZDOTDIR/plugins/git-prompt.zsh/git-prompt.zsh
source $ZDOTDIR/plugins/git-prompt.zsh/examples/multiline.zsh
source $ZDOTDIR/plugins/zsh-uv-env/zsh-uv-env.plugin.zsh

source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
