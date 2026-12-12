if [ -d $HOME/.dotfiles ]; then
    DOTFILES=$HOME/.dotfiles
else
    DOTFILES=$HOME/repo/dotfiles
fi

export VISUAL='code -w'

case $OSTYPE in
    darwin*) PLATFORM=darwin ;;
    linux*)  PLATFORM=linux ;;
esac

zstyle ':omz:plugins:eza' 'icons' yes

VSCODE=code

[ -f $DOTFILES/zshrc_$PLATFORM ] && source $DOTFILES/zshrc_$PLATFORM

if [ -f "$ANTIDOTE_ZSH" ]; then
    source $ANTIDOTE_ZSH
    antidote load $DOTFILES/zsh_plugins.txt
fi

autoload -U compinit promptinit

PATH=$HOME/bin:$HOME/.local/bin:$PATH
export PAGER='less'
export EDITOR=$(which nvim)
alias vim="$EDITOR"

if [ -f $HOME/.zshrc_local ]; then
    source $HOME/.zshrc_local
fi

if [ -d $HOME/.microsandbox/bin ]; then
    PATH=$HOME/.microsandbox/bin:$PATH
fi
