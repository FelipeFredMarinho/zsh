export ZDOTDIR=$HOME/.config/zsh
export DOTCONFIG=$HOME/.config
export DOTFILES=$HOME/.config/dotfiles/
export EDITOR=nvim

#. "$HOME/.cargo/env"
#export PATH="$PATH:$(go env GOPATH)/bin"

# if [[ -z "$" ]]; then
export PATH="$PATH:$HOME/.local/bin"
# fi

if [[ -f "$HOME/.Xauthority" ]]; then
  XORG=$HOME/.config/Xorg
  XAUTHORITY=$HOME/.Xauthority
fi

