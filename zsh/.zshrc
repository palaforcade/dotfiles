# Completions (must come before compinit)
FPATH="$(brew --prefix)/share/zsh-completions:$FPATH"
autoload -Uz compinit
compinit

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE

# Plugins (via Homebrew)
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Tools
eval "$(zoxide init zsh)"
eval "$(fnm env --use-on-cd)"
eval "$(fzf --zsh)"
eval "$(starship init zsh)"

# Aliases
alias vim="nvim"
alias zchat="$HOME/GitHub/zchat/zchat"
alias cdf='cd "$(find . -type d | fzf)"'

# Override tmux to attach to existing session instead of creating a new one
tmux() {
  if [ $# -eq 0 ]; then
    command tmux attach 2>/dev/null || command tmux
  else
    command tmux "$@"
  fi
}

# Direnv config
eval "$(direnv hook zsh)"
