#   -----------------------------   #
#              COLOURS              #
#   -----------------------------   #

# Foreground
BLACK='\e[30m'
BLUE='\e[34m'
GREEN='\e[32m'
CYAN='\e[36m'
RED='\e[31m'
PURPLE='\e[35m'
BROWN='\e[33m'
LIGHTGRAY='\e[90m'
DARKGRAY='\e[30m'
LIGHTBLUE='\e[34m'
LIGHTGREEN='\e[32m'
LIGHTCYAN='\e[36m'
LIGHTRED='\e[31m'
LIGHTPURPLE='\e[35m'
YELLOW='\e[33m'
WHITE='\e[37m'

# Background
BG_BLACK='\e[40m'
BG_RED='\e[41m'
BG_GREEN='\e[42m'
BG_YELLOW='\e[43m'
BG_BLUE='\e[44m'
BG_PURPLE='\e[45m'
BG_CYAN='\e[46m'
BG_WHITE='\e[47m'

BOLD='\e[1m'

# Reset
NC='\e[0m' # No Colour

#   -----------------------------   #
#              EXPORTS              #
#   -----------------------------   #

if [ -d /opt/homebrew/bin ]; then
	export PATH="/opt/homebrew/bin:$PATH"
fi

export PATH=$PATH:$HOME/.vimpkg/bin
export PATH=$PATH:$HOME/bin

export FIGNORE=.csproj:.meta

# Detect macOS vs Linux so BSD and BusyBox options match the host
IS_DARWIN=false
[[ "$OSTYPE" == darwin* ]] && IS_DARWIN=true

if $IS_DARWIN; then
	export CLICOLOR=1
	export LSCOLORS=ExFxBxDxCxegedabagacad
	export BLOCKSIZE=1k
fi

# Erase duplicate entries from history
export HISTCONTROL=erasedups

# Skip interactive setup in non-interactive shells such as scp
[[ $- != *i* ]] && return

#   ------------------------------   #
#              SETTINGS              #
#   ------------------------------   #

shopt -s compat42
shopt -s promptvars
shopt -s cdspell
shopt -s autocd
shopt -s dirspell
shopt -s expand_aliases

#   -----------------------------   #
#              IMPORTS              #
#   -----------------------------   #

# Bash completion (Homebrew on macOS, system packages on Alpine/Linux)
if [[ -r "/opt/homebrew/etc/profile.d/bash_completion.sh" ]]; then
	. "/opt/homebrew/etc/profile.d/bash_completion.sh"
elif [[ -r "/etc/profile.d/bash_completion.sh" ]]; then
	. "/etc/profile.d/bash_completion.sh"
elif [[ -r "/usr/share/bash-completion/bash_completion" ]]; then
	. "/usr/share/bash-completion/bash_completion"
fi

# Source git-prompt.sh explicitly on HAOS where bash completion does not load it
if ! declare -F __git_ps1 >/dev/null && [[ -r "/usr/share/git-core/git-prompt.sh" ]]; then
	source "/usr/share/git-core/git-prompt.sh"
fi

# bashrc
if [ -f ~/.bash_prompt ]; then
	source ~/.bash_prompt
fi

# Aliases
if [ -f ~/.bash_aliases ]; then
	source ~/.bash_aliases
fi

# Private configs
if [ -f ~/.bash_private ]; then
	source ~/.bash_private
fi

# Input settings
if [ -f ~/.inputrc ]; then
	bind -f ~/.inputrc
fi

# asdf setup
[ -f $HOME/.asdf/asdf.sh ] && source $HOME/.asdf/asdf.sh
[ -f $HOME/.asdf/completions/asdf.bash ] && source $HOME/.asdf/completions/asdf.bash

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init.bash 2>/dev/null || :
