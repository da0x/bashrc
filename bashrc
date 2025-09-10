# ~/.bashrc

# Suppress macOS "default shell is now zsh" message
export BASH_SILENCE_DEPRECATION_WARNING=1

echo "#!/bin/bash"
echo "                                                                "
echo "     ╱╲ ___.   .__             ╱╲ ___.                 .__      "
echo "    ╱ ╱ ╲_ │__ │__│ ____      ╱ ╱ ╲_ │__ _____    _____│  │__   "
echo "   ╱ ╱   │ __ ╲│  │╱    ╲    ╱ ╱   │ __ ╲╲__  ╲  ╱  ___╱  │  ╲  "
echo "  ╱ ╱    │ ╲_╲ ╲  │   │  ╲  ╱ ╱    │ ╲_╲ ╲╱ __ ╲_╲___ ╲│   Y  ╲ "
echo " ╱ ╱     │___  ╱__│___│  ╱ ╱ ╱     │___  (____  ╱____  >___│  ╱ "
echo " ╲╱          ╲╱        ╲╱  ╲╱          ╲╱     ╲╱     ╲╱     ╲╱  "
echo "----------------------------------------------------------------"

# 1. Add ~/bin to PATH if it exists
if [ -d "$HOME/bin" ]; then
    export PATH="$HOME/bin:$PATH"
fi

# 2. Better shell history
export HISTCONTROL=ignoredups:erasedups  # No duplicate commands in history
export HISTSIZE=5000                     # More history in memory
export HISTFILESIZE=10000                # More history in file
shopt -s histappend                      # Append instead of overwrite

# 3. Git shortcuts
alias s='git status'
alias pull='git pull'
alias push='git push'
alias commit='git commit'
alias amend='git commit --amend'
alias log='git log --oneline --graph --decorate'
alias branch='git branch'
alias clone='git clone'

# 4. eza (modern ls) aliases
alias ls='eza -lh --git --icons --group-directories-first'
alias tree='eza --tree --level=2 --long --icons --git'

# 5. Quick navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# 7. Misc speed-ups
alias gs='git switch'
alias co='git checkout'
alias d='git diff'
alias b='git branch -v'
alias add='git add'
alias stash='git stash'
alias p='~/.pulumi/bin/pulumi'
alias pulumi='~/.pulumi/bin/pulumi'
alias preview='pulumi preview'

# 8. Load bash completions if available (helps with git, docker, etc.)
if [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
fi

# 9. Nice prompt with git branch
parse_git_branch() {
    git branch 2>/dev/null | sed -n '/\* /s///p'
}
export PS1="\[\033[01;32m\]\u@\h \[\033[00m\]\[\033[01;34m\]\w\[\033[33m\] \$(parse_git_branch)\[\033[00m\] $ "

eval "$(/opt/homebrew/bin/brew shellenv)"

# Add Docker Desktop CLI to PATH
export PATH="/usr/local/bin:$PATH"


# add Pulumi to the PATH
export PATH=$PATH:/Users/da/.pulumi/bin

