# dotfiles

I type on [Colemak](https://colemak.com/) and use the same four keys to move around Vim, Neovim and tmux.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/invio-inchiostro.png">
  <img src="assets/invio-carta.png" width="100%" alt="Mio, a white cat, sleeps across the keys while Neo, a black cat, sits on the amber Enter key.">
</picture>

<kbd>h</kbd> left  ·  <kbd>n</kbd> down  ·  <kbd>e</kbd> up  ·  <kbd>i</kbd> right

In Vim and Neovim, press the key to move the cursor. To move between splits, press `Space w` first in Neovim or `Ctrl-t` in tmux.

## Try it in Vim

With Git and Vim installed, open this page in a read-only session using [my Vim mappings](.vimrc).

```sh
git clone https://github.com/mateonunez/dotfiles ~/.dotfiles
cd ~/.dotfiles
vim -Nu .vimrc -i NONE -n -R README.md
```

Press `n` to move down a line and `e` to come back. Try `dd` to jump to the top. Quit with `:q`. Your own vimrc stays in place.

## Pick what you need

I use these files on macOS. Run the setup commands from `~/.dotfiles`. Back up existing files and directories at the destinations first. Each link points into this checkout, so edits here affect the next launch.

[Editors](#editors) · [Terminal](#terminal) · [tmux](#tmux) · [Git profiles](#git-profiles) · [Worktrees](#worktrees)

### Editors

**Vim** keeps swap and undo files out of the project.

```sh
mkdir -p ~/.vim/swap ~/.vim/undo
ln -s "$PWD/.vimrc" ~/.vimrc
```

**Neovim** uses [lazy.nvim](https://github.com/folke/lazy.nvim). Start with Neovim 0.11 or newer. The first launch downloads plugins and Mason installs development tools.

```sh
mkdir -p ~/.config
ln -s "$PWD/.config/nvim" ~/.config/nvim
nvim
```

Press `Space` and pause to see the shortcuts. I use `Space f f` to find a file, `Space f g` to search the project with ripgrep and `Space b` to open the tree. See the [Neovim guide](.config/nvim/README.md) for editing, debugging and tests.

**VS Code** uses [these settings](.vscode/settings.json) and [these shortcuts](.vscode/keybindings.json). Merge the parts you want into your user settings. Vitesse Dark shares Ghostty’s amber cursor and terminal colors. In the integrated terminal, `Alt-n` and `Alt-e` switch terminals. Add `Ctrl` to move between panes.

### Terminal

I use [OpenMono](https://github.com/anomalyco/openmono/releases) in VS Code and OpenMono Nerd in Ghostty and the integrated terminal. Install the regular, bold, italic and bold italic faces in Font Book. In Terminal.app, choose OpenMono Nerd Regular under **Settings → Profiles → Text**.

[Ghostty](.config/ghostty/config.ghostty) pairs the [dark theme](.config/ghostty/themes/mateonunez) with Catppuccin Latte in light mode. Look for the amber cursor in dark mode.

```sh
mkdir -p ~/.config/ghostty
ln -s "$PWD/.config/ghostty/themes" ~/.config/ghostty/themes
ln -s "$PWD/.config/ghostty/config.ghostty" ~/.config/ghostty/config.ghostty
```

My [Zsh config](.zshrc) uses Oh My Zsh, zsh-autosuggestions and [Powerlevel10k](.p10k.zsh). Review the aliases before borrowing them. Some Git shortcuts skip hooks and `gpfn` force-pushes. To use just the profile switcher, [source one file](#git-profiles).

### tmux

My [tmux config](.tmux.conf) builds on [Oh my tmux!](https://github.com/gpakosz/.tmux). The [local settings](.tmux.conf.local) enable plugin updates on launch and reload.

```sh
ln -s "$PWD/.tmux.conf" ~/.tmux.conf
ln -s "$PWD/.tmux.conf.local" ~/.tmux.conf.local
```

Press `Ctrl-t`, release it, then use a key below. Press `Ctrl-t` twice to send a literal `Ctrl-t`.

| After `Ctrl-t` | Action |
| --- | --- |
| `-` / `_` | Split top and bottom / side by side |
| `h` / `n` / `e` / `i` | Focus the pane to the left / below / above / right |
| `H` / `N` / `E` / `I` | Resize in the same directions |
| `Ctrl-n` / `Ctrl-e` | Previous / next tab |
| `Ctrl-h` / `Ctrl-i` | Previous / next workspace |
| `l` / `Shift-Tab` | Last tab / last workspace |
| `[` | Enter copy mode |

In copy mode, move with `h n e i`, press `v` to start selecting and `j` or `Ctrl-c` to copy with macOS `pbcopy`. Press `Esc` to leave.

#### Pitwall

[Pitwall](https://github.com/mateonunez/pitwall) shows me which coding agent needs a reply. With **Settings → Feature Preview → Automanaged** enabled, workspace navigation follows the bar. Otherwise it follows tmux session order. `Tab` also goes forward because some terminals send it for `Ctrl-i`.

![Synthetic tmux session with Review selected and the Working tabs still visible](assets/tmux-navigation.png)

[Watch the navigation demo (MP4)](assets/tmux-navigation.mp4)

After `Ctrl-t`, press `Space` or `t` for the dashboard, `a` for the next lane that needs you or `R` to restore. In the dashboard, type to filter, move with `Ctrl-n` and `Ctrl-e`, then press `Enter`.

TPM can install Pitwall. To use a local checkout instead, start with empty link destinations.

```sh
mkdir -p ~/src ~/.tmux/plugins ~/.local/bin
git clone https://github.com/mateonunez/pitwall ~/src/pitwall
ln -s ~/src/pitwall ~/.tmux/plugins/pitwall
ln -s ~/src/pitwall/bin/pitwall ~/.local/bin/pitwall
```

Run `pitwall install --write` if you want to install agent hooks for Claude Code and Codex.

### Git profiles

Source [the Zsh integration](shell/git-profile.zsh) after completion setup. It adds [gitswitch](scripts/gitswitch) and the other scripts to your path.

```sh
source ~/.dotfiles/shell/git-profile.zsh
gitswitch list
```

Create a file such as `~/.gitconfig.personal` with your Git name, email and signing settings. Keep these files outside the repo. `gitswitch init` keeps existing settings, saves the first backup as `~/.gitconfig.bak` and appends an include for `~/.gitconfig.active`. It selects a profile automatically only when exactly one email matches.

```sh
gitswitch init
gitswitch use personal
gitswitch current
git var GIT_AUTHOR_IDENT
```

`current` shows the selected profile. Run the last command inside the project to check the author Git will actually use. Repository settings can override the profile.

### Worktrees

I use [GWM](https://github.com/kbrdn1/gwm-cli) to group repositories without moving them. Each workspace is a directory of relative symlinks. The [registry](.config/gwm/workspaces) lists one `scope|directory` per line. Set `GWM_WORKSPACES_FILE` for a different registry.

```sh
brew install kbrdn1/tap/gwm lazygit lumen
mkdir -p ~/.config/gwm ~/.local/bin
ln -s "$PWD/.config/gwm/config.toml" ~/.config/gwm/config.toml
ln -s "$PWD/.config/gwm/workspaces" ~/.config/gwm/workspaces
mkdir -p "$(lazygit --print-config-dir)"
ln -s "$PWD/.config/lazygit/config.yml" "$(lazygit --print-config-dir)/config.yml"
ln -s "$PWD/scripts/gwm-codediff" ~/.local/bin/gwm-codediff
ln -s "$PWD/scripts/gwm-workspace" ~/.local/bin/gwm-workspace
ln -s "$PWD/scripts/lumen-colemak" ~/.local/bin/lumen-colemak
gwm config get tui.keys.down
```

You should see `["n", "Down"]`. With `~/.local/bin` on your path, try a workspace for this checkout.

```sh
gwm-workspace create personal/writing
gwm-workspace add writing "$PWD"
gwm-workspace repos writing
gwm-workspace open writing
```

Use `gwm-workspace list` to find it again. A short name works when unique. To remove just the link, run `gwm-workspace remove writing .dotfiles`. With no arguments, `gwm-workspace` runs GWM in the current folder.

In Neovim, `Space g w` opens the picker. Use `:GwmWorkspace writing` to go straight there or `:GwmFolder [path]` for a folder. `:GwmWorkspaceAdd` and `:GwmWorkspaceRemove` manage links. Quit with `q` to return to the editor.

| In GWM | Action |
| --- | --- |
| `n` / `e` | Next / previous worktree |
| `N` / `E` | Create / rename a worktree |
| `Enter` | Exit into the selected worktree |
| `l` / `L` | Open lazygit in an overlay / fullscreen |
| `r` / `R` | Review a three-dot comparison in [CodeDiff](scripts/gwm-codediff) |
| `u` | Watch uncommitted changes with [lumen](https://github.com/jnsahaj/lumen) |
| `t` | Open the worktree in a tmux pane |
| `a` | Inspect coding agent sessions |

#### Colemak in lumen

With Cargo installed, run [`lumen-colemak`](scripts/lumen-colemak) to build the latest release with [my patch](patches/lumen-colemak.patch). Pass a tag to pin a release. Keep `~/.local/bin` ahead of Homebrew on your path and rebuild after updates.

| Action | lumen | Colemak |
| --- | --- | --- |
| down / up | `j` / `k` | `n` / `e` |
| scroll right | `l` | `i` |
| next / prev file | `ctrl+j` / `ctrl+k` | `ctrl+n` / `ctrl+e` |
| next / prev commit (stacked) | `ctrl+l` / `ctrl+h` | `I` / `H` |
| next / prev search match | `n` / `N` | `j` / `k` |
| edit file, edit annotation | `e` | `E` |
| annotate / all annotations | `i` / `I` | `a` / `A` |

## Checks

From the checkout, run `bash tests/smoke.sh` for Git profiles and workspace links in a temporary home. Run `nvim --headless -u NONE -i NONE -l tests/keymaps.lua` for the editor shortcuts.

[MIT license](LICENSE) · [mateonunez.co](https://mateonunez.co/)
