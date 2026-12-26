# Neovim on Colemak

[Back to dotfiles](../../README.md) · [Install Neovim settings](../../README.md#editors) · [Window shortcuts](#windows-and-tabs) · [Plugin settings](lua/plugins/)

Press `Space` and pause for the key guide. Try `Space f f` to open a file, `Space b` to browse the tree or `Space w -` to split the window.

[init.lua](init.lua) sets the leaders before loading [options](lua/config/options.lua), [keymaps](lua/config/keymaps.lua), [GWM](lua/config/gwm.lua) and [lazy.nvim](lua/config/lazy.lua). Plugin files live in [editing](lua/plugins/editing/), [Git](lua/plugins/git/), [language tools](lua/plugins/language/) and the [main plugin folder](lua/plugins/).

## Colemak key map

Use `h n e i` for left, down, up and right. These mappings apply in normal, visual and operator-pending modes. Insert mode keeps the letters you type.

| Colemak | Vim action |
| --- | --- |
| `d` | `g` (command prefix) |
| `e` | `k` (up) |
| `f` | `e` (word end) |
| `g` | `t` (until character) |
| `i` | `l` (right) |
| `j` | `y` (yank) |
| `k` | `n` (next search match) |
| `l` | `u` (undo) |
| `n` | `j` (down) |
| `o` | `p` (paste) |
| `p` | `r` (replace character) |
| `r` | `s` (substitute) |
| `s` | `d` (delete) |
| `t` | `f` (find character) |
| `u` | `i` (insert) |
| `y` | `o` (open line) |

Shift gives the uppercase Vim command. In normal and visual modes, `Y` and `D` use the system clipboard instead.

**Compound remaps**

| Colemak | QWERTY action       |
|:-------:|:-------------------:|
| `dd`    | `gg` (go to top)    |
| `df`    | `ge`                |
| `dF`    | `gE`                |
| `jj`    | `yy` (yank line)    |
| `jf` / `jF` | `yf` / `yF` |
| `gg` / `gG` | `tt` / `tT` |

**System clipboard**

| Key   | Action                          |
|:-----:|---------------------------------|
| `Y`   | Copy to system clipboard        |
| `yY`  | Copy whole line to clipboard    |
| `D`   | Cut to system clipboard         |
| `dD`  | Cut whole line to clipboard     |

### `<leader>` = `Space`

Type each shortcut as printed. A single `f` moves to the end of a word. After `Space`, the two letters in `ff` are literal. The same rule applies to `Space g p` for pull requests and `Space r r` for the nearest test.

## Exploring plugins and keymaps

**Built-in commands (no extra plugin needed):**

| Command | What it shows |
|---------|---------------|
| `:Lazy` | All installed plugins — update, install, profile |
| `:Mason` | LSP servers and formatters — install / uninstall |
| `:checkhealth` | Health status of every plugin |
| `<leader>fc` | Search all available commands via Telescope |
| `<leader>fh` | Search all help docs via Telescope |

**which-key** — press `<Space>` and wait ~0.5 s. A popup lists every binding under that prefix. Works for any prefix: `<leader>`, `]`, `[`.

Groups shown in the popup:

| Prefix | Group |
|--------|-------|
| `<leader>a` | ai / claude |
| `<leader>c` | code / LSP |
| `<leader>d` | diff (codediff) |
| `<leader>f` | find (telescope) |
| `<leader>h` | git hunks |
| `<leader>g` | git / github (octo, lazygit) |
| `<leader>r` | run / test (neotest) |
| `<leader>x` | trouble / diagnostics |
| `<leader>v` | debug (DAP) |
| `<leader>m` | harpoon |
| `<leader>p` | pitwall (agent lanes) |
| `<leader>w` | window (splits) |
| `<leader>t` | tabs |
| `]` / `[` | next / prev |

---

## Shortcuts

> **`]` / `[` navigation at a glance:**
> `]h`/`[h` = git hunk · `]x`/`[x` = diagnostic (LSP buf) or conflict (diff buf) · `]e`/`[e` = function · `]c`/`[c` = class · `]v`/`[v` = diff hunk · `]m`/`[m` = harpoon · `]f`/`[f` = file (codediff)

### Windows and tabs

**Windows**

| Key | Action |
|-----|--------|
| `<leader>wh` / `<leader>wn` / `<leader>we` / `<leader>wi` | Focus left / down / up / right |
| `<leader>w-` | Horizontal split |
| `<leader>w\` | Vertical split |
| `<leader>wq` | Close window |
| `<leader>wH` / `<leader>wO` | Resize **left** (wider) / **right** (narrower), one step |
| `<leader>wI` / `<leader>wN` | Resize **up** (taller) / **bottom** (shorter), one step |
| `<leader>wr` | **Resize submode** — then tap `h`←wider `o`→narrower `i`↑taller `n`↓shorter, `=` equalize; `q`/`<Esc>` exits |
| `<leader>w=` | Equalize all windows |

**Tabs**

| Key | Action |
|-----|--------|
| `<leader>tt` | New tab |
| `<leader>tn` | Next tab (one-shot) |
| `<leader>tp` | Previous tab (one-shot) |
| `<leader>tx` | Close tab |
| `<leader>tc` | **Tab submode** — then `h`/`i` switch prev/next, `H`/`I` move tab left/right; `q`/`<Esc>` exits |

Use `Ctrl-g` to leave terminal input mode. The terminal program still receives `Esc`.

### Treesitter

Syntax highlighting, indentation, and incremental selection for all languages via [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter).

Parsers auto-installed: `typescript`, `tsx`, `javascript`, `lua`, `json`, `jsonc`, `yaml`, `toml`, `markdown`, `bash`, `dockerfile`, `rust`, `python`, `html`, `css`, `gitignore`.

| Key | Action |
|-----|--------|
| `<C-space>` | Expand selection (incremental) |
| `<bs>` | Shrink selection |

---

### Mason

LSP server installer — [mason.nvim](https://github.com/williamboman/mason.nvim) + [mason-lspconfig](https://github.com/williamboman/mason-lspconfig.nvim).

Open the UI with `:Mason`. On first launch, the following tools are auto-installed:

| Tool | Purpose |
|------|---------|
| `lua-language-server`, `typescript-language-server`, `pyright`, `rust-analyzer` | LSP (core) |
| `tailwindcss-language-server`, `css-lsp`, `html-lsp`, `marksman` | LSP (web / markdown) |
| `vscode-eslint-language-server`, `yaml-language-server`, `taplo`, `dockerfile-language-server`, `bash-language-server`, `clangd` | LSP (extra) |
| `biome` | Formatter (JS/TS/JSON) |
| `stylua` | Formatter (Lua) |
| `prettierd` | Formatter (CSS/HTML/YAML/Markdown/MDX) |
| `eslint_d`, `ruff`, `shellcheck`, `markdownlint` | Linters (via nvim-lint) |

Add more tools to the `ensure_installed` list in `lua/plugins/language/mason.lua`.

---

### Conform

Formatting via [conform.nvim](https://github.com/stevearc/conform.nvim), mirroring your VS Code defaults: **Biome** for JS/TS/JSON, **Stylua** for Lua, **prettierd** for CSS/HTML/YAML/Markdown/MDX.

| Key | Action |
|-----|--------|
| `<leader>z` | Format buffer manually (`z` is not remapped in Colemak) |

`:ConformInfo` shows the resolved formatters for the current buffer.

---

### pitwall

The coding agents [pitwall](https://github.com/mateonunez/pitwall) tracks in tmux, from inside Neovim. The plugin ships in the pitwall repo (`lua/pitwall`) and loads only inside tmux. It drives the pitwall CLI, so it has no state of its own.

| Key | Action |
|-----|--------|
| `<leader>pp` | Pick a lane (Telescope, with its screen as the preview): `⏎` goes to it in tmux, `<C-f>` opens its folder here (tab-local `cd`, then find files), `1` `2` `3` answer it when it asks (after a confirm) |
| `<leader>pc` | `cd` this tab to a lane's folder, its worktree |

The statusline shows `◆2 ✓1` in amber when lanes wait on you: two ask, one finished.

---

### Harpoon

Per-project file bookmarks for fast jumping — [harpoon2](https://github.com/ThePrimeagen/harpoon/tree/harpoon2).

Designed for monorepo workflows: bookmark the 3–4 files you're actively editing and jump between them without Telescope.

| Key | Action |
|-----|--------|
| `<leader>m` | Add current file to list (`m` not remapped) |
| `<leader>M` | Open harpoon quick menu |
| `<leader>1` – `<leader>4` | Jump directly to slot 1–4 |
| `]m` | Next file in list |
| `[m` | Prev file in list |

---

### Telescope

Fuzzy finder — [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) + [fzf-native](https://github.com/nvim-telescope/telescope-fzf-native.nvim).

| Keymap | Action |
|--------|--------|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>fh` | Help tags |
| `<leader>fr` | Recent files |
| `<leader>fc` | Commands |
| `<leader>fd` | Diagnostics |

**Inside a picker (Colemak-aware):**

| Key | Mode | Action |
|-----|:----:|--------|
| `n` | normal | Move down |
| `e` | normal | Move up |
| `<C-n>` | insert | Move down |
| `<C-e>` | insert | Move up |
| `q` | normal | Close |

---

### File explorer — Neo-tree

| Keymap | Action |
|--------|--------|
| `<leader>b` | Toggle Neo-tree |

**Navigation**:

| Physical key | Action |
|:------------:|--------|
| `n` | Move cursor down |
| `e` | Move cursor up |
| `i` | Open / expand node |
| `h` | Close / collapse node |
| `q` | Close tree |

> Use `<Del>` to delete a file. The default `d` action is disabled.

---

### LSP

Config in `lua/plugins/language/lsp.lua`. Servers enabled: `lua_ls`, `ts_ls`, `rust_analyzer`, `pyright`, `tailwindcss`, `eslint`, `yamlls`, `taplo`, `cssls`, `html`, `marksman`, `dockerls`, `bashls`, `clangd`. Edit the `vim.lsp.enable({…})` list to add more.

**Inlay hints** (parameter names / inferred types, like VS Code) are enabled automatically for any server that supports them; toggle per-buffer with `<leader>ci`. Diagnostics show inline virtual text + signs.

All bindings use the `<leader>c` prefix (`c` = code, not remapped).

| Keymap | Action |
|--------|--------|
| `<leader>ch` | Hover documentation |
| `<leader>ca` | Code action |
| `<leader>cw` | Rename symbol |
| `<leader>cq` | Go to definition |
| `<leader>cv` | References |
| `<leader>cm` | Go to implementation |
| `<leader>cx` | Diagnostics float |
| `<leader>ci` | Toggle inlay hints |
| `<leader>cr` | Refactor menu (extract / inline — normal + visual) |
| `<leader>cs` | Symbols outline (aerial) |
| `]x` | Next diagnostic |
| `[x` | Prev diagnostic |

> **IDE UX (no keymaps, automatic):** `refactoring.nvim` powers `<leader>cr`; `aerial.nvim` the `<leader>cs` outline; **barbecue** shows breadcrumbs in the winbar; **dressing** turns code-action / rename / refactor pickers into floats; **fidget** shows LSP progress; **ts-error-translator** rewrites cryptic TS errors (like `pretty-ts-errors`).

---

### Linting — nvim-lint

[nvim-lint](https://github.com/mfussenegger/nvim-lint) runs standalone linters where the LSP doesn't, on write / read / leaving insert. Each linter no-ops when a project has no matching config, so they're safe to leave on.

| Filetype | Linter |
|----------|--------|
| JS / TS (+ react) | `eslint_d` |
| Python | `ruff` |
| Shell | `shellcheck` |
| Markdown | `markdownlint` |

---

### Debugging — nvim-dap

[nvim-dap](https://github.com/mfussenegger/nvim-dap) + [dap-ui](https://github.com/rcarriga/nvim-dap-ui) + virtual-text, with adapters installed via `mason-nvim-dap` (Python `debugpy`, JS/TS `js-debug`, Rust/C `codelldb`) — the equivalent of your VS Code `debugpy` / `cpptools`.

**Hot path uses VS Code's F-keys** (layout-independent):

| Key | Action |
|-----|--------|
| `<F5>` | Start / continue |
| `<F9>` | Toggle breakpoint |
| `<F10>` | Step over |
| `<F11>` | Step into |
| `<F12>` | Step out |

**Full group** — `<leader>v` (debug; `v` is a free, Colemak-safe leader key):

| Key | Action |
|-----|--------|
| `<leader>vv` / `<leader>vc` | Start / continue |
| `<leader>vb` / `<leader>vB` | Toggle / conditional breakpoint |
| `<leader>vo` / `<leader>vi` / `<leader>vu` | Step over / into / out |
| `<leader>vd` | Toggle DAP UI |
| `<leader>ve` | Eval expression (normal/visual) |
| `<leader>vr` / `<leader>vl` / `<leader>vt` | REPL / run last / terminate |

The DAP UI opens automatically when a session starts and closes when it ends. (Colemak: dap-ui's default `e`=edit-value is moved to `E` so `e` still navigates the UI windows.)

---

### Completion — blink.cmp

[blink.cmp](https://github.com/Saghen/blink.cmp) replaces nvim-cmp. Ctrl combos work in **insert mode** — unaffected by Colemak noremap.

| Key | Action |
|-----|--------|
| `<C-Space>` | Trigger / toggle docs |
| `<C-n>` | Select next item |
| `<C-p>` | Select prev item |
| `<CR>` | Accept suggestion |
| `<C-e>` | Hide menu |
| `<Tab>` | Next snippet stop / next item |
| `<S-Tab>` | Prev snippet stop / prev item |

---

### Lualine

Statusline matching the tmux color palette (dark background, amber active mode, blue insert, red/visual, green command). `globalstatus = true` — single bar across all splits.

---

### Gitsigns

Git hunk decorations in the sign column. `<leader>h` prefix (`h` = hunk, not remapped).

| Keymap | Action |
|--------|--------|
| `]h` | Next hunk |
| `[h` | Prev hunk |
| `<leader>ha` | Stage hunk |
| `<leader>hx` | Reset hunk |
| `<leader>hA` | Stage entire buffer |
| `<leader>hX` | Reset entire buffer |
| `<leader>hv` | Preview hunk |
| `<leader>hb` | Blame current line (full) |
| `<leader>hB` | Toggle inline blame (GitLens-style, on by default) |
| `<leader>hq` | Send hunks to quickfix |

---

### Git / GitHub — gwm + octo + lazygit

Local git is split across **gitsigns** (hunks/blame, above), **codediff**
(diff/history/conflicts, below), and these tools:

- [`gwm`](https://github.com/kbrdn1/gwm-cli) — multi-repository worktree and coding-agent workspace. `:GwmWorkspace` opens a curated workspace in a native floating terminal; quitting `gwm` closes the float and restores editor focus. The `gwm-workspace` launcher must be on `PATH`.
- [octo.nvim](https://github.com/pwntester/octo.nvim) — GitHub PRs / issues / reviews (your `vscode-pull-request-github`). Needs the authenticated `gh` CLI.
- [lazygit.nvim](https://github.com/kdheepak/lazygit.nvim) opens lazygit in a floating terminal. Follow the [setup instructions](../../README.md#worktrees) to link [its Colemak bindings](../lazygit/config.yml) in the directory reported by `lazygit --print-config-dir`.

| Key | Action |
|-----|--------|
| `<leader>gw` | worktree workspace (`gwm`) |
| `<leader>gg` | LazyGit (git client) |
| `<leader>gp` / `<leader>gP` | GitHub: PR list / create PR |
| `<leader>gi` | GitHub: issue list |
| `<leader>gv` | GitHub: review PR |

---

### Testing — neotest

[neotest](https://github.com/nvim-neotest/neotest) with jest / vitest / python adapters. `<leader>r` = run/test.

| Key | Action |
|-----|--------|
| `<leader>rr` / `<leader>rf` | Run nearest / file |
| `<leader>rd` | Debug nearest test (uses nvim-dap) |
| `<leader>rl` | Run last |
| `<leader>rs` / `<leader>ro` / `<leader>rp` | Summary / output / output panel |

> Colemak: the summary's default `e`=expand-all and `i`=jumpto are moved to `E`/`I` so `n`/`e`/`i` navigate the tree.

---

### Editing polish

- **multicursor.nvim** — VS Code-style multiple cursors. `<C-n>` adds a cursor at the next match of the word/selection, `<C-x>` skips, `<C-Up>`/`<C-Down>` add by line; `<Esc>` clears. (Ctrl + arrows — layout-independent.)
- **nvim-colorizer** — inline colour swatches for hex/rgb/tailwind (`naumovs.color-highlight`).
- **todo-comments** — highlights `TODO`/`FIXME`/etc.; `]t`/`[t` jump, `<leader>xt` (trouble), `<leader>ft` (telescope).
- **indent-blankline** — indent guides with active-scope highlight.
- **nvim-ts-autotag** — auto-close/rename JSX & HTML tags.

---

### Trouble

Diagnostics and LSP results panel — [trouble.nvim](https://github.com/folke/trouble.nvim).

| Keymap | Action |
|--------|--------|
| `<leader>xx` | Toggle workspace diagnostics |
| `<leader>xb` | Toggle buffer diagnostics |
| `<leader>xq` | Toggle quickfix list |
| `<leader>xv` | Toggle LSP definitions / references |

**Inside the Trouble panel:**

| Key | Action |
|:---:|--------|
| `n` | Next item |
| `e` | Prev item |
| `q` / `<esc>` | Close |

### Autopairs

[nvim-autopairs](https://github.com/windwp/nvim-autopairs) — auto-closes `()`, `{}`, `[]`, `""`, etc. Treesitter-aware (won't pair inside strings/comments). blink.cmp handles brackets on completion.

| Key | Action |
|-----|--------|
| `<M-e>` | Fast-wrap: wrap the nearest pair around cursor |

---

### Surround

[nvim-surround](https://github.com/kylechui/nvim-surround) — add, change, delete surrounding characters.

Default triggers (`ys`/`cs`/`ds`) all collide with Colemak remaps, so everything is rebased on `z` (not remapped).

| Physical keys | Action | Example |
|---------------|--------|---------|
| `za` + motion + char | Add surrounding | `za` + `w` + `"` → wrap word in `"` |
| `zaa` | Surround current line | |
| `zx` + char | Delete surrounding | `zx` + `"` → remove `"` |
| `zc` + old + new | Change surrounding | `zc` + `"` + `'` → `"` → `'` |
| `Z` (visual) | Surround selection | |

---

### Treesitter text objects

[nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects) — select/jump by function, class, block.

Use these literal sequences after an operator, for example `j a e` to yank a function.

| Object | Outer | Inner |
| --- | --- | --- |
| Function | `ae` | `le` |
| Class | `ac` | `lc` |
| Block | `ab` | `lb` |
| Parameter | `aa` | `la` |

**Jump to next/prev function or class:**

| Key | Action |
|-----|--------|
| `]e` | Next function start |
| `[e` | Prev function start |
| `]c` | Next class start |
| `[c` | Prev class start |

---

### Grug-far — search & replace

[grug-far.nvim](https://github.com/MagicDuck/grug-far.nvim) — project-wide ripgrep search & replace in a buffer. Supports regex, flags, and live preview.

| Key | Action |
|-----|--------|
| `<leader>sr` | Open search & replace panel |
| `<leader>sw` | Open with word under cursor pre-filled |

---

### Claude Code — agentic AI in the editor

[claudecode.nvim](https://github.com/coder/claudecode.nvim) — runs the Claude Code CLI inside Neovim over the same WebSocket IDE protocol used by the official VS Code / JetBrains extensions. Gives in-editor diff review (accept / reject Claude's changes), selection sharing, and `@`-file mentions.

**Prerequisites:** the [`claude`](https://docs.claude.com/en/docs/claude-code) CLI on your `PATH` (authenticate once with `claude` in a terminal). No `ANTHROPIC_API_KEY` env var needed — the CLI handles auth.

> Uses Neovim's **native** terminal (`provider = "native"`, `split_side = "right"`, 35% width), so it pulls in no extra UI dependency — only `plenary.nvim`, which is already installed.

**Bindings** — `<leader>a` prefix (`a` = ai, not remapped in Colemak):

| Key | Mode | Action |
|-----|:----:|--------|
| `<leader>ac` | n | Toggle Claude terminal |
| `<C-l>` | n, t | Toggle Claude — **also works from inside the terminal** |
| `<leader>af` | n | Focus Claude window |
| `<leader>ar` | n | Resume a previous session |
| `<leader>aC` | n | Continue last conversation |
| `<leader>am` | n | Select model |
| `<leader>ab` | n | Add current buffer to context |
| `<leader>as` | v | Send visual selection to Claude |
| `<leader>as` | neo-tree | Add file/folder under cursor |
| `<leader>aa` | n | Accept Claude's proposed diff |
| `<leader>ad` | n | Reject Claude's proposed diff |

**Terminal mode (Colemak-aware):** when focused inside the Claude terminal you are in **terminal mode** — keystrokes go to the Claude TUI, not Neovim, so `<leader>` maps don't fire there.

- `<C-l>` — one press toggles Claude show/hide from anywhere, terminal mode included. It's a `<cmd>` mapping, so it runs without disturbing Claude's input. (Trade-off: shadows normal-mode `<C-l>` redraw, and Claude itself never receives `<C-l>`.)
- `<C-g>` / `<C-\><C-n>` — exit terminal mode → normal mode (e.g. to scroll/yank Claude's output), then re-enter with `a`/`u`. The `<C-g>` alias lives in `keymaps.lua` (global, any `:terminal`); both are unaffected by the Colemak noremap, which only touches normal/visual/operator modes.

---

### CodeDiff — VSCode-style diff view

[codediff.nvim](https://github.com/esmuellert/codediff.nvim) — two-tier diff highlighting (line-level + character-level), side-by-side and inline layouts, git explorer, file history, and merge conflict resolution. Uses the same diff engine as VSCode.

> **Colemak note:** All keymaps inside the diff window are **buffer-local**, so physical keys work correctly — they override the global noremap (same rule as Neo-tree). `]v`/`[v` are used for hunk navigation to keep `]c`/`[c` free for treesitter class jumps.

**Open CodeDiff** (global, normal mode):

| Key | Action |
|-----|--------|
| `<leader>dg` | Open git diff explorer (changed files) |
| `<leader>df` | Diff current file vs HEAD |
| `<leader>dh` | File history (commit log) |

**Commands:**

| Command | Action |
|---------|--------|
| `:CodeDiff` | Git status explorer |
| `:CodeDiff HEAD~5` | Compare working tree vs 5 commits ago |
| `:CodeDiff main...` | PR-style diff (only your branch changes) |
| `:CodeDiff file HEAD` | Current file vs HEAD |
| `:CodeDiff history` | Per-commit history viewer |
| `:CodeDiff --inline` | Force inline (unified) layout |

**Inside diff view — navigation:**

| Key | Action |
|-----|--------|
| `]v` / `[v` | Next / prev hunk |
| `]f` / `[f` | Next / prev file (explorer/history) |
| `t` | Toggle side-by-side ↔ inline layout |
| `gc` | Toggle compact mode (fold unchanged regions) |
| `g?` | Show help (all available keys) |
| `q` | Close diff tab |

**Inside diff view — staging / hunks:**

| Key | Action |
|-----|--------|
| `-` | Stage / unstage current file |
| `<leader>hs` | Stage hunk under cursor |
| `<leader>hu` | Unstage hunk under cursor |
| `<leader>hr` | Discard hunk (working tree only) |
| `do` | Get change from other buffer (vimdiff-style) |
| `dp` | Put change to other buffer |
| `ih` | Textobject: select hunk (`vih` = visual, `yih` = yank) |

**Explorer panel** (inside the file list):

| Key | Action |
|-----|--------|
| `<CR>` | Open diff for selected file |
| `K` | Hover: preview file diff |
| `R` | Refresh git status |
| `i` | Toggle list ↔ tree view |
| `S` / `U` | Stage all / unstage all |
| `X` | Discard changes (restore file) |
| `<leader>b` | Toggle explorer visibility |
| `<leader>de` | Focus explorer panel |
| `gm` | Align moved code blocks across panes |

**Merge conflict resolution** (`<leader>d` group, active in conflict diff view):

| Key | Action |
|-----|--------|
| `<leader>di` | Accept incoming (theirs) |
| `<leader>dc` | Accept current (ours) |
| `<leader>db` | Accept both |
| `<leader>dx` | Discard (keep base) |
| `<leader>dI` | Accept ALL incoming |
| `<leader>dC` | Accept ALL current |
| `<leader>dB` | Accept ALL both |
| `<leader>dX` | Discard ALL |
| `]x` / `[x` | Next / prev conflict |

> Conflict keymaps moved off `<leader>c` (our code/LSP group) to `<leader>d`. `]x`/`[x` are buffer-local in the conflict view and don't shadow LSP diagnostic jumps (which are buffer-local to LSP buffers).
