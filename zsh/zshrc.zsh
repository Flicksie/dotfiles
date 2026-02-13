# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git)
source $ZSH/oh-my-zsh.sh
# VS Code command
code() {
    open -a "Visual Studio Code" "$@"
}

eval "$(oh-my-posh init zsh --config /Users/lyra/zsh_theme.json)"

alias ll='ls -laGh'
alias zshrc='code ~/.zshrc'
alias reload='source ~/.zshrc'
alias pls='sudo'
alias gs='git status'
alias gp='git pull'
alias gc='git commit -m'
alias gca='git commit --amend'
alias gco='git checkout'
alias pjs='cd ~/devproj'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

if [ -d "$HOME/zsh_aliases" ]; then
  for file in "$HOME/zsh_aliases"/**/*.zsh; do
    [ -e "$file" ] && source "$file"
  done
fi
