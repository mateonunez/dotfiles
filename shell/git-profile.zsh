# Source after compinit to enable completion.
path=("${${(%):-%x}:A:h:h}/scripts" $path)
typeset -U path

alias gsw='gitswitch'
alias gswitch='gitswitch'
alias gswitch-use='gitswitch use'
alias gswitch-list='gitswitch list'
alias gswitch-current='gitswitch current'

_gitswitch_completion() {
  local state
  _arguments '1:command:(init use list current help)' '2:argument:->argument'
  if [[ $state == argument && $words[2] == use ]]; then
    local -a profiles
    profiles=("${(@f)$(gitswitch list --names)}")
    compadd -a profiles
  fi
}

if (( $+functions[compdef] )); then
  compdef _gitswitch_completion gitswitch gswitch gsw
fi

# Add git_profile to POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS to show the selection.
function prompt_git_profile() {
  local profile_file="${HOME}/.git_profile"
  [[ -s "$profile_file" ]] || return
  local profile=$(<"$profile_file")
  p10k segment -f 214 -i '⊶' -t "$profile"
}

# instant_prompt_* must always make the same p10k segment calls so that the
# instant prompt is rendered correctly before the shell is fully initialised.
function instant_prompt_git_profile() {
  prompt_git_profile
}
