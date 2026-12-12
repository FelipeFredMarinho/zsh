export ZDOTDIR=$HOME/.config/zsh
export DOTCONFIG=$HOME/.config
export DOTFILES=$HOME/.config/dotfiles/
export EDITOR=nvim
export SHELL=/bin/zsh

# if [[ -z "$" ]]; then
export PATH="$PATH:$HOME/.local/bin"
# fi

export PATH="$PATH:$HOME/.cargo/bin"
# export "$HOME/.cargo/env"
#export PATH="$PATH:$(go env GOPATH)/bin"


if [[ -f "$HOME/.Xauthority" ]]; then
  XORG=$HOME/.config/Xorg
  XAUTHORITY=$HOME/.Xauthority
fi

if [[ -d "/home/linuxbrew" ]]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv zsh)"
  export HOMEBREW_NO_SANDBOX_LINUX=1
fi
