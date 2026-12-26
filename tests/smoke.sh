#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd -P)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
export HOME=$PWD PATH="$root/scripts:$PATH" GIT_CONFIG_NOSYSTEM=1
unset TMUX GIT_CONFIG_GLOBAL GIT_DIR GIT_WORK_TREE XDG_CONFIG_HOME

reject() {
  if "$@" >/dev/null 2>&1; then
    echo "expected failure: $*" >&2
    exit 1
  fi
}

git config --file .gitconfig core.editor nvim
git config --file .gitconfig user.email one@example.org
git config --file .gitconfig.one user.email one@example.org
git config --file .gitconfig.two user.email two@example.org
echo '# ~/.gitconfig.active' >> .gitconfig
cp .gitconfig original
gitswitch init
cmp original .gitconfig.bak
gitswitch init
[[ $(git config --file .gitconfig --get-all --path include.path) == "$HOME/.gitconfig.active" ]]
[[ $(cat .git_profile) == one ]]
[[ $(gitswitch list --names) == $'one\ntwo' ]]
gitswitch use two
reject gitswitch use active
reject gitswitch use bak
reject gitswitch use typo
[[ $(git config --global --includes user.email) == two@example.org ]]
[[ $(git config --global core.editor) == nvim ]]
[[ $(cat .git_profile) == two ]]

ln -s "$root" .dotfiles
env -i HOME="$HOME" PATH=/usr/bin:/bin zsh -f -c '
  source ~/.dotfiles/.zshrc
  [[ $(command -v gitswitch) == "$1/scripts/gitswitch" && $aliases[gsw] == gitswitch ]]
' _ "$root"

export GWM_WORKSPACES_FILE=$HOME/registry
echo 'test|~/work spaces' > registry
gwm-workspace create test/notes
gwm-workspace add notes "$root"
reject gwm-workspace add notes "$root"
[[ $(gwm-workspace list --format names) == test/notes ]]
[[ $(gwm-workspace list --format tsv) == $'test/notes\t1\t'"$(pwd -P)/work spaces/notes" ]]
[[ $(gwm-workspace repos notes) == "${root##*/}"$'\t'"$root" ]]
ln -s "$root" "work spaces/other"
reject gwm-workspace remove notes ../other
[[ -L "work spaces/other" ]]
gwm-workspace remove notes "${root##*/}"
[[ -z $(gwm-workspace repos notes) ]]

mkdir ambiguous
cd ambiguous
export HOME=$PWD
cp ../original .gitconfig
cp ../.gitconfig.one .gitconfig.first
cp ../.gitconfig.one .gitconfig.second
gitswitch init
[[ ! -L .gitconfig.active ]]
gitswitch use first
echo '[broken' > .gitconfig.bad
reject gitswitch use bad
[[ $(readlink .gitconfig.active) == "$HOME/.gitconfig.first" ]]

echo "Shell smoke tests passed"
