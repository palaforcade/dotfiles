# Enable Powerlevel10k instant prompt (must stay at the top)
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

# Add completions path BEFORE sourcing Oh My Zsh
fpath+=${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions/src

plugins=(
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
    zsh-completions
    colored-man-pages
    command-not-found
    sudo
)

source $ZSH/oh-my-zsh.sh

# Prompt
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Tools
eval "$(zoxide init zsh)"
eval "$(fnm env --use-on-cd)"

# Aliases
alias vim="nvim"
alias zchat="$HOME/GitHub/zchat/zchat"

# Override tmux to attach to existing session instead of creating a new one
tmux() {
  if [ $# -eq 0 ]; then
    command tmux attach 2>/dev/null || command tmux
  else
    command tmux "$@"
  fi
}
