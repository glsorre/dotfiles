DOTFILES=$HOME/.dotfiles
autoload -U compinit promptinit

if [ -d $HOME/.local/bin ]; then
    PATH=$HOME/.local/bin:$PATH
fi

if [ -d $HOME/bin ]; then
    PATH=$HOME/bin:$PATH
fi

export VISUAL='code -w'

BREW_PREFIX=
case $OSTYPE in
    darwin*) 
        PLATFORM=darwin
        if [ -d /opt/homebrew ]; then
             BREW_PREFIX=/opt/homebrew
        fi
        ;;
    linux*)
        PLATFORM=linux
        if [ -d /home/linuxbrew/.linuxbrew ]; then
            BREW_PREFIX=/home/linuxbrew/.linuxbrew
        fi
        ;;
esac

if [ -n "$BREW_PREFIX" ] && [ -x "$BREW_PREFIX/bin/brew" ]; then
    eval "$($BREW_PREFIX/bin/brew shellenv)"
fi

if [ -n "$BREW_PREFIX" ] && [ -f "$BREW_PREFIX/share/antidote/antidote.zsh" ]; then
    ANTIDOTE_ZSH=$BREW_PREFIX/share/antidote/antidote.zsh
else
    ANTIDOTE_ZSH=$HOME/.antidote/antidote.zsh
fi

[ -f $DOTFILES/zshrc_$PLATFORM ] && source $DOTFILES/zshrc_$PLATFORM

source $ANTIDOTE_ZSH

if [ -f $HOME/.zshrc_local ]; then
    source $HOME/.zshrc_local
fi

if  [ -f $HOME/.local/bin/mise ]; then
    eval "$($HOME/.local/bin/mise activate zsh)"
fi

if [ -d $HOME/.microsandbox/bin ]; then
    PATH=$HOME/.microsandbox/bin:$PATH
fi

if command -v ubi >/dev/null 2>&1; then
    export UBI_IN="$HOME/bin"
fi

if command -v vivid >/dev/null 2>&1; then
    export MANPAGER="vivid less -R"
    export LS_COLORS="$(vivid generate solarized-light)"
fi
antidote load $DOTFILES/zsh_plugins.txt

source <(antidote init)

if command -v eza >/dev/null 2>&1; then
    zstyle ':omz:plugins:eza' 'icons' yes
    antidote bundle ohmyzsh/ohmyzsh path:plugins/eza
fi

# Check $commands, not `command -v`: the eza plugin defines an `lsd` alias
if (( $+commands[lsd] )); then
    antidote bundle z-shell/zsh-lsd
fi

VSCODE=code

export PAGER='less'
export EDITOR=$(which nvim)
alias vim="$EDITOR"

