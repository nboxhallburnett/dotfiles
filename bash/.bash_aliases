#   -----------------------------   #
#      COMMONLY USED FUNCTIONS      #
#   -----------------------------   #

# Detect macOS vs Linux so BSD and BusyBox command flags match the host
IS_DARWIN=false
[[ "$OSTYPE" == darwin* ]] && IS_DARWIN=true

if $IS_DARWIN; then
	alias edf="code ~/Git/dotfiles/"
fi
alias evi="vi ~/.vimrc"

# Shortcut for running curl with JSON headers
alias curl-json="curl -H \"Accept: application/json\" -H \"Content-Type: application/json\""

# Print out public ssh key
alias public-key="cat ~/.ssh/id_*.pub"

if $IS_DARWIN; then
	alias sizeof="stat -f%z"
else
	alias sizeof="stat -c%s"
fi

alias symlink="ln -s"

# Vi style exit for bash
alias :q="exit"

# Restart the bash process
alias rb="exec bash -l"
alias restart-bash="exec bash -l"

#   -----------------------------   #
#           GIT SHORTCUTS           #
#   -----------------------------   #

alias g="git"
alias gm="git checkout package-lock.json ; git checkout master && git pull --tags --prune upstream master && git push origin master --no-verify && git fetch origin && npm i"
alias gcm="git commit -m"
alias gca="git commit --amend"
alias gcam="git commit --amend -m"
alias gcb="git checkout -b"
alias grv="git remote -v"
alias gfu="git fetch upstream"
alias gmu="git merge upstream/master"
alias gs="git st"
alias gds="git diff -w --stat"
alias gdlc="git dsf --cached HEAD^ | less -SRc --tabs=4 --pattern '^(Date|added|deleted|modified): '"
alias gc="git checkout"
alias gl="git lds"
alias gb="git branch"
alias ga="git add"
alias gai="git add -i" # Interactive staging
pr() { git pr "$@" ; npm i ; }
pr-remote() { git pr-remote "$@" ; npm i ; }

# Pass the diff through less, so we get nice scrolling
gd() { git dsf $@ | less --tabs=4 -SRc --pattern '^(Date|added|deleted|modified|renamed): '; }
# Same as gd, but for the currently staged changes
gdc() { git dsf --cached $@ | less --tabs=4 -SRc --pattern '^(Date|added|deleted|modified|renamed): '; }

# Remove branches that have been merged into master, excluding master and the currently checked out branch
alias git-trim-branches="git branch --merged master | grep -v -e 'master' -e '\*' | xargs -n 1 git branch -d; git fetch --prune"
alias git-trim-remote-branches="git branch -r --merged | grep -v master | grep origin | sed 's/origin\///' | xargs -n 1 git push --delete origin"
alias gtb="git-trim-branches"

#   -----------------------------   #
#       MAKE TERMINAL BETTER        #
#   -----------------------------   #

if $IS_DARWIN; then
	alias ls='ls -GFh'                          # Preferred 'ls' implementation
	alias ll="ls -FGlAhp"                       # Shortcut for detailed 'ls' command
else
	alias ls='ls -Fh --color=auto'              # Preferred 'ls' implementation
	alias ll="ls -FlAhp --color=auto"           # Shortcut for detailed 'ls' command
fi

# BusyBox cp/mv/mkdir reject -v unless GNU coreutils or macOS BSD tools are present
if $IS_DARWIN || cp --version >/dev/null 2>&1; then
	alias cp='cp -iv'                           # Preferred 'cp' implementation
	alias mv='mv -iv'                           # Preferred 'mv' implementation
	alias mkdir='mkdir -pv'                     # Preferred 'mkdir' implementation
else
	alias cp='cp -i'                            # Preferred 'cp' implementation
	alias mv='mv -i'                            # Preferred 'mv' implementation
	alias mkdir='mkdir -p'                      # Preferred 'mkdir' implementation
fi

# Full less supports --version and --tabs=4 while BusyBox less does not
if less --version >/dev/null 2>&1; then
	alias less='less -FSRc --tabs=4'            # Preferred 'less' implementation
fi

alias rm='/bin/rm -i'                       # Preferred 'rm' implementation
alias count="wc -l"                         # | count a command to return the line count of the output
cd() { builtin cd "$@" ; ll ; }             # Always list directory contents upon 'cd'
alias ~="cd ~"                              # Go to home dir
alias ..='cd ../'                           # Go back 1 directory level
alias ...='cd ../../'                       # Go back 2 directory levels
alias ....='cd ../../../'                   # Go back 3 directory levels
alias c='clear'                             # Clear terminal display
mcd () { mkdir -p "$1" && cd "$1" ; }       # Makes new Dir and jumps inside

alias tree="tree -L 2 -C -I '.git|node_modules'"

#   ---------------------------------------   #
#      SYSTEMS OPERATIONS & INFORMATION       #
#   ---------------------------------------   #

if $IS_DARWIN; then
	alias cleanup-ds="find . -type f -name '*.DS_Store' -ls -delete"              # Recursively delete .DS_Store files
	alias finder-show-hidden='defaults write com.apple.finder ShowAllFiles TRUE'  # Show hidden files in Finder
	alias finder-hide-hidden='defaults write com.apple.finder ShowAllFiles FALSE' # Hide hidden files in Finder
fi
