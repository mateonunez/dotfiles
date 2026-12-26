# Keep the instant prompt above anything that writes to the terminal.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

typeset -U path
export PYENV_ROOT="$HOME/.pyenv"
path=("$PYENV_ROOT/bin" $path)
if (( $+commands[pyenv] )); then
  eval "$(pyenv init -)"
fi

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git zsh-autosuggestions)
if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  source "$ZSH/oh-my-zsh.sh"
  bindkey '^ ' autosuggest-accept
fi

# Aliases
alias k="kubectl"
alias mk="minikube kubectl --"
alias ~='cd ~'
alias ..='cd ..'
alias c='clear'
alias cl='clear ; ls -lah'
alias cll='clear ; ls -l'
alias ct='clear ; npm run test'
alias dc='docker compose'
alias n='node'
alias p='python3'
alias t='npm run test'
alias c_m='cd ~/source/mateonunez'
alias gs='git status'
alias gbc='git branch | cat'
alias gpn='git push --no-verify'
alias gpfn='git push --force --no-verify'
alias gcnm='git commit -n -m'
alias gcsnm='git commit -S -n -m'
alias ce='claude'
alias cx='codex'
alias show-agents='cl .claude/agents'
alias ta='tmux a'
alias pi-minimax='pi --provider amazon-bedrock --model minimax.minimax-m2.5'
alias pi-sonnet='pi --provider amazon-bedrock --model anthropic.claude-sonnet-4-6'

[[ -r ~/.p10k.zsh ]] && source ~/.p10k.zsh
[[ -r ~/.dotfiles/shell/git-profile.zsh ]] && source ~/.dotfiles/shell/git-profile.zsh

export NVM_DIR="$HOME/.nvm"
[[ -s /opt/homebrew/opt/nvm/nvm.sh ]] && source /opt/homebrew/opt/nvm/nvm.sh
[[ -s /opt/homebrew/opt/nvm/etc/bash_completion.d/nvm ]] && source /opt/homebrew/opt/nvm/etc/bash_completion.d/nvm

path=("$HOME/.openfang/bin" /opt/homebrew/opt/postgresql@18/bin $path "$HOME/.local/bin")
[[ -r ~/.cargo/env ]] && source ~/.cargo/env

export BUN_INSTALL="$HOME/.bun"
[[ -s "$BUN_INSTALL/_bun" ]] && source "$BUN_INSTALL/_bun"
path=(
  "$HOME/.grok/bin"
  "$HOME/.opencode/bin"
  "$HOME/.packages/istio-1.29.2/bin"
  "$HOME/.antigravity/antigravity/bin"
  "$BUN_INSTALL/bin"
  $path
)

if (( $+commands[codex] )); then
  eval "$(codex completion zsh)"
fi
