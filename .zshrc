# Path to oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="agnoster"

# Plugins to load.
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git)

source $ZSH/oh-my-zsh.sh

export PATH=$HOME/Library/Python/3.9/bin:/opt/homebrew/bin:$PATH


###############################################################################
# Pyenv                                                                       #
###############################################################################

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"


###############################################################################
# AWS CLI Autocompleter                                                       #
###############################################################################

autoload bashcompinit && bashcompinit
autoload -Uz compinit && compinit
complete -C aws_completer aws


###############################################################################
# Helper functions                                                            #
###############################################################################

# Enter a running Docker container.
function denter() {
 if [[ ! "$1" ]] ; then
     echo "You must supply a container ID or name."
     return 0
 fi

 docker exec -it $1 bash
 return 0
}


###############################################################################
# Aliases                                                                     #
###############################################################################

alias oldvim="/usr/bin/vim"
alias vim="nvim"
alias k="kubectl"
alias doc="cd ${HOME}/Documents"
alias deb="docker run --rm -i -t -v $(pwd):/data debian bash"

# Git aliases.
alias gc="git commit -am"
alias gri="git rebase -i HEAD^1"
