# One set of habits for Zed, Cursor, Devin and Antigravity

Goal: the same keys do the same thing in every editor, so there is nothing to relearn and no fragile per-editor tricks. The keybindings below are applied to Cursor and Devin (see "Applied to Cursor and Devin"). Antigravity and Neovim are unchanged.

## What is installed today

| Editor | Config path | Vim layer | Notes |
|--------|-------------|-----------|-------|
| Zed 1.31 | `~/.config/zed/` | Zed vim mode | This repo |
| Cursor (active profile "KitsuneKode") | `~/.config/Cursor/User/profiles/-a31d786/` | vscode-neovim 1.20.1 (`~/.cursor/extensions`) | The default profile at `~/.config/Cursor/User/settings.json` is nearly empty; new windows open the KitsuneKode profile |
| Devin ("Devin - Next") | `~/.config/Devin - Next/User/` | vscode-neovim 1.20.1 (`~/.devin-next/extensions`) | Same vscode-neovim block as Cursor; `ctrl+k` bound to `devin.prioritized.command.open` |
| Antigravity | `/usr/bin/antigravity` points to `/opt/Antigravity` | none | See below |
| Neovim (LazyVim 8) | `~/.config/nvim/` | native | `lazyvim.plugins.extras.vscode` enabled; `lua/plugins/vscode-extend.lua` adds `<leader>e`, `<leader>bd`, `<leader>bo` through `require("vscode").call` |

**Antigravity finding:** the installed `antigravity` binary (`/opt/Antigravity`) is an Electron app with only `resources/app.asar` and no VS Code `product.json`, so it looks like the Antigravity agent desktop app, not the VS Code-based IDE. There is also `~/.config/Antigravity IDE/User/` (History, globalStorage, snippets, workspaceStorage) but no `settings.json` or `keybindings.json`, so the IDE has run at some point and was never configured. If you use the Antigravity IDE (the VS Code fork):

1. Install `asvetliakov.vscode-neovim` from Open VSX (the fork's extension panel uses Open VSX).
2. Put settings and keybindings in `~/.config/Antigravity IDE/User/` (see "One source of truth" below).
3. Check its app name in Help > About and add it to `fork_action` in `vscode-forks/vscode-leader.lua`.

The agent desktop app has no editor keymap to configure.

## Recommendation

### 1. Keep vscode-neovim, not VSCodeVim

vscode-neovim runs your real Neovim and loads `~/.config/nvim`, so `jk`, text objects, surround, leap, yanky and the LazyVim leader are the same code as in the terminal. VSCodeVim is a separate emulation with its own config format, which means a second keymap to keep in sync.

The stability settings you already use in Cursor and Devin are the right ones. Use the same block in every fork:

```jsonc
"vscode-neovim.neovimExecutablePaths.linux": "/usr/bin/nvim",
"vscode-neovim.compositeKeys": { "jk": { "command": "vscode-neovim.escape" } },
"vscode-neovim.ctrlKeysForNormalMode": ["d", "u", "n", "i", "o"],
"vscode-neovim.ctrlKeysForInsertMode": ["a", "c", "h", "j", "m", "o", "r", "t", "u", "w"],
"extensions.experimental.affinity": { "asvetliakov.vscode-neovim": 1 },
"keyboard.dispatch": "keyCode",
```

- `extensions.experimental.affinity` runs vscode-neovim in its own extension host, so a slow AI extension cannot lag your typing.
- The short `ctrlKeysForNormalMode` list means only `ctrl-d/u` (scroll), `ctrl-n`, `ctrl-i/o` (jump list) go to Neovim. Every other Ctrl key keeps its Cursor/VS Code meaning (`ctrl-p`, `ctrl-b`, `ctrl-l`, `ctrl-k` ...), which is exactly the Ctrl layer in Zed.
- `jk` as a composite key escapes without a timeout glitch in VS Code.

Known pitfalls and what to do:

| Problem | Mitigation |
|---------|------------|
| Cursor jumps or undo gets out of sync after an AI edit or multi-file refactor | Press `escape` once so vscode-neovim resyncs; undo AI edits with the fork's reject button instead of `u` |
| Multi-cursor does not behave like VS Code | Use vim tools (`:%s`, visual block `ctrl-v`, `cgn` + `.`), or switch to insert mode and use VS Code's `ctrl+d` (add next match), which vscode-neovim passes through there |
| Ctrl keys type the wrong thing on a non-US layout | `keyboard.dispatch: "keyCode"` (already set) |
| `ctrl-w hjkl` does nothing | `w` is not in `ctrlKeysForNormalMode`, so `ctrl+w` closes the tab. Use the `ctrl+h/j/k/l` bindings from `vscode-forks/keybindings.jsonc`. Optionally add `"w"` to the list to get vim window commands, at the cost of `ctrl+w` closing tabs (use `space b d`) |
| LazyVim leader maps that call Snacks or LSP fail silently | LSP maps (`<leader>ca`, `cr`, `cf`) only exist on LspAttach, which never fires in VS Code. Map them to VS Code commands (done in `vscode-leader.lua`) |
| Neovim errors on startup inside the fork | Check the "vscode-neovim" output channel (`logOutputToConsole` is on). Guard terminal-only plugins with `if vim.g.vscode then return {} end` |

### 2. One mental model

| Action | Zed | Cursor / Devin / Antigravity IDE (VS Code command) | Neovim (LazyVim) |
|--------|-----|-----------------------------------------------------|------------------|
| Find files | `space space`, `space f f`, `ctrl-p` | `<leader><space>` (extra), `<leader>ff` -> `workbench.action.quickOpen`; `ctrl+p` | `<leader><space>`, `<leader>ff` |
| Grep project | `space /`, `space s g` | `<leader>/` (extra) -> `workbench.action.findInFiles` | `<leader>/`, `<leader>sg` |
| Switch tab | `space ,` | `<leader>,` -> `workbench.action.showAllEditors` | `<leader>,` |
| Explorer | `space e`, `ctrl-b` | `<leader>e` -> `workbench.action.toggleSidebarVisibility`; `ctrl+b` | `<leader>e` |
| Close tab / others | `space b d` / `space b o` | `workbench.action.closeActiveEditor` / `workbench.action.closeOtherEditors` | `<leader>bd` / `<leader>bo` |
| Next / previous tab | `L` / `H`, `] b` / `[ b` | `L` / `H` (extra) | `L` / `H`, `]b` / `[b` |
| Split right / down | `space \|` / `space -` | `workbench.action.splitEditorRight` / `workbench.action.splitEditorDown` | `<leader>\|` / `<leader>-` |
| Code action | `space c a` | `editor.action.quickFix` | `<leader>ca` |
| Rename | `space c r` | `editor.action.rename` | `<leader>cr` |
| Format | `space c f` | `editor.action.formatDocument` | `<leader>cf` |
| Symbols in file / project | `space s s` / `space s S` | `<leader>ss` (extra) -> `workbench.action.gotoSymbol` / `workbench.action.showAllSymbols` | `<leader>ss` / `<leader>sS` |
| Diagnostics | `space x x` | `workbench.actions.view.problems` | `<leader>xx` |
| lazygit | `space g g` | new terminal + `lazygit` | `<leader>gg` |
| Git status panel | `space g s` | `workbench.view.scm` | `<leader>gs` |
| AI chat | `space a a`, `ctrl-i` | `workbench.action.toggleAuxiliaryBar`; Cursor `ctrl+i` / `ctrl+l` | `<leader>aa` (sidekick) |
| Inline AI edit | `ctrl-k` (visual), `space a p` | Cursor `ctrl+k`; Devin `devin.prioritized.command.open` | n/a |
| Terminal toggle | `ctrl-/` | `ctrl+/` -> `workbench.action.terminal.toggleTerminal`; `<leader>ft` (extra) | `<c-/>`, `<leader>ft` |
| Pane focus | `ctrl-h/j/k/l` (normal mode) | `workbench.action.navigateLeft/Down/Up/Right` (normal mode) | `<c-h/j/k/l>` |
| Save from insert | `ctrl-s` | `ctrl+s` -> save + `vscode-neovim.escape` | `<c-s>` |
| Move line / selection | `alt-j` / `alt-k` (normal, visual), `J` / `K` (visual) | same keys, sent to Neovim as `<A-j>` / `<A-k>` | `<A-j>` / `<A-k>` |
| Leave insert | `jk` | `jk` composite key | `jk` |

### 3. One source of truth

Keep the shared VS Code pieces in one place and link them into each fork, so a fix lands everywhere at once:

- **Keybindings**: one file, based on [`vscode-forks/keybindings.jsonc`](vscode-forks/keybindings.jsonc). Symlink it as `keybindings.json` into:
  - `~/.config/Cursor/User/profiles/-a31d786/`
  - `~/.config/Devin - Next/User/`
  - `~/.config/Antigravity IDE/User/`

  Fork-only bindings (Devin `ctrl+k`, Cursor composer keys) are commented in that file. If a fork needs them, give that fork a copy instead of a symlink.
- **Settings**: VS Code has no include mechanism, so keep one fragment with the vscode-neovim block from section 1 plus the shared editor settings (theme, fonts, `editor.lineNumbers: relative`, `editor.formatOnSave`) and paste or merge it into each fork's `settings.json`. Fork-specific keys (`cursor.*`, `devin.*`) stay only in that fork's file.
- **Leader keys**: only in Neovim. Replace the body of `setup_vscode_keymaps` in `~/.config/nvim/lua/plugins/vscode-extend.lua` with [`vscode-forks/vscode-leader.lua`](vscode-forks/vscode-leader.lua). All three forks load the same nvim config, so they get the same leader automatically.
- **Zed**: this repo. Its `keymap.json` uses the same LazyVim names.

Before symlinking, back up each fork's current file (for example `keybindings.json.bak`), because a fork can rewrite the file when you change a shortcut in its UI.

## Applied to Cursor and Devin

The entries from [`vscode-forks/keybindings.jsonc`](vscode-forks/keybindings.jsonc) were merged by hand into each fork's own `keybindings.json`, after the existing bindings, so nothing was symlinked and every older user binding is still there. Settings were not changed: both forks already had the vscode-neovim block from section 1.

| Editor | File changed | Backup |
|--------|--------------|--------|
| Cursor (profile "KitsuneKode") | `~/.config/Cursor/User/profiles/-a31d786/keybindings.json` | `keybindings.json.bak-20261204-165228` next to it |
| Devin | `~/.config/Devin - Next/User/keybindings.json` | `keybindings.json.bak-20261204-165228` next to it |

Cursor's default-profile `~/.config/Cursor/User/keybindings.json` was left alone, because every workspace and empty window uses the KitsuneKode profile.

Added in both: `ctrl+h/j/k/l` pane focus (normal mode, side bar, panel), `alt+j` / `alt+k` and visual `J` / `K` to move lines. Added in Cursor only: `shift+enter` in the terminal (Devin already had it). Already present in both: `ctrl+s` save and escape in insert mode, the split keys.

What changed for keys that were already bound:

- `ctrl+/` had `"when": "terminal.active"`, so before the first terminal existed it toggled a line comment. It now always toggles the terminal, as in Zed. Use `gcc` / `gc` to comment.
- `ctrl+k` in vim normal mode, and in the side bar or panel, now moves focus up. In Cursor that replaces inline edit and the `ctrl+k` chords (`ctrl+k ctrl+s` and so on) in those places; in Devin it replaces `devin.prioritized.command.open` there. Both still work in insert and visual mode.
- `ctrl+l` in normal mode moves focus right instead of opening the Cursor chat. `ctrl+j` in normal mode, the side bar or panel moves focus down instead of toggling the panel. `ctrl+h` in normal mode moves focus left instead of opening replace.
- Visual `J` no longer joins lines and visual `K` no longer shows hover. Normal-mode `J` (join) and `K` (hover) are unchanged.

To undo, copy a backup over the changed file.

### 4. What not to do

- Do not remap core vim motions (`hjkl`, `w/b/e`, `s`, `f`, `ctrl-w`). Every remap is one more thing that differs from stock Neovim and from servers you SSH into.
- Do not bind `ctrl-h/j/k/l` globally. Keep them to normal mode and panel lists. In the terminal they are shell keys (`ctrl-l` clear, `ctrl-h` backspace, `ctrl-k` kill line), and in insert mode or chat inputs `ctrl-k`/`ctrl-l` are the AI keys.
- Do not define leader maps in both `keybindings.json` and Neovim. VS Code would see `space` first in some modes and not in others, which is the "works here, broken there" bug. Leader keys live in Neovim only.
- Do not duplicate what LazyVim's vscode extra already maps (`<leader><space>`, `<leader>/`, `<leader>ss`, `<leader>ft`, `<leader>fT`, `<c-/>`, `H`, `L`).
- Do not add `space` bindings in insert mode anywhere.
- Do not keep two vim extensions active in one fork (vscode-neovim plus VSCodeVim).

## Settings worth copying between editors

From the Cursor and Devin settings, these match what Zed already does and are worth keeping in every fork: relative line numbers, sticky scroll, bracket pair colours, format on save, and `telemetry.telemetryLevel: "off"`. The look differs between the editors. Cursor and Devin use the NvChad Tokyonight theme with `material-icon-theme`, while Zed uses `NvChad Tokyodark` with `Warm Charmed Icons`. Cursor and Devin use MonoLisa as the editor font, while Zed uses DankMono Nerd Font Mono. Pick one theme, icon set and font if you want the editors to look the same.
