# Zed config: Cursor keys, LazyVim leader, stock Vim

Personal [Zed](https://zed.dev) 1.31 configuration. The goal is one set of habits across Zed, Cursor, Devin and Neovim, so switching editors does not mean relearning keys.

## Philosophy: three layers

| Layer | Where it comes from | Shared with |
|-------|---------------------|-------------|
| **Ctrl keys** | `base_keymap: "Cursor"` (VS Code meanings: `ctrl-p`, `ctrl-shift-p`, `ctrl-l`, `ctrl-k`, `ctrl-b`, `ctrl-/` ...) | Cursor, Devin, Antigravity IDE |
| **`space` leader** | `keymap.json`, LazyVim names (`space f f`, `space b d`, `space g g`, `space a a` ...) | Neovim (LazyVim), vscode-neovim in the VS Code forks |
| **Vim motions** | Stock Zed vim mode, not remapped (`ctrl-w hjkl`, `gc`, `]b`, `:%s`, `cx`, `gR` ...) | Everywhere |

Custom bindings are kept small. Anything not bound lives in the command palette (`ctrl-shift-p`).

Full key list: [Keybinds.md](Keybinds.md). Using the other editors with the same habits: [docs/cross-editor.md](docs/cross-editor.md).

## Files

| File | Purpose |
|------|---------|
| `settings.json` | Editor, vim, fonts, themes, agent, edit predictions |
| `keymap.json` | The three-layer keymap (JSONC) |
| `tasks.json` | lazygit plus Bun dev/test/build/typecheck/lint tasks |
| `themes/` | Local theme files (`nord-theme.json`, `rxyhn-theme.json`) |
| `Keybinds.md` | Every custom binding, grouped by layer, plus what changed |
| `Tips.md` | Non-obvious Zed and vim tricks |
| `docs/operating-guide.md` | Layout, daily flow, settings worth knowing |
| `docs/workflow.md` | Editing and agent workflows |
| `docs/cross-editor.md` | Shared setup for Cursor, Devin and Antigravity, and what was applied to Cursor and Devin |
| `docs/vscode-forks/` | Shared keybindings (merged into Cursor and Devin) and vscode-neovim leader maps (not applied) |
| `docs/examples/AGENTS.project.example.md` | Template for project-level agent rules |
| `AGENTS.md` | Rules for anyone (human or agent) editing this repo |

## What the settings do

| Area | Value |
|------|-------|
| Fonts | `DankMono Nerd Font Mono` for buffer (18), terminal (17) and agent panel (17); `SF Pro Text` for the UI (17); `SF Mono` in markdown preview |
| Theme | Dark `NvChad Tokyodark` (nvchad-theme extension), light `Catppuccin Latte` (catppuccin extension), mode dark |
| Icons | `Warm Charmed Icons` (charmed-icons extension) |
| Vim | `vim_mode: true`, smartcase find, relative line numbers (absolute in insert mode) |
| Which-key | Enabled, 300 ms delay, so pausing after `space` shows the leader menu |
| Edit predictions | On (`show_edit_predictions: true`), Zed's default provider, `allow_data_collection: "no"` |
| Agent | External agent server `devin` (registry). Inline assistant model `opencode` / `go/deepseek-v4-pro`. Panel docked right, threads sidebar left |
| Tool permissions | `agent.tool_permissions.default: "confirm"`, but most tools are set to `allow`: terminal, edit_file, write_file, create_directory, copy_path, fetch, search_web, skill and the context7 MCP tools. `move_path` stays `confirm`. Tools not listed fall back to `confirm` |
| Sandbox | `agent.sandbox_permissions.allow_unsandboxed: true`, write access to `~/.npm`, network to GitHub and the npm registry |
| Layout | Project panel and outline panel on the left, agent on the right, terminal at the bottom. Minimap `auto`, vertical scrollbar hidden |
| Telemetry | Diagnostics and metrics off |

## Tasks

Defined in `tasks.json`. The Bun tasks need the matching script in the project's `package.json`.

| Task | Command | Key |
|------|---------|-----|
| lazygit | `lazygit -p $ZED_WORKTREE_ROOT` | `space g g` |
| dev (bun) | `bun run dev` | `space r d` |
| test (bun) | `bun run test` | `space r t` |
| build (bun) | `bun run build` | `space r r` picker |
| typecheck (bun) | `bun run typecheck` | `space r r` picker |
| lint (bun) | `bun run lint` | `space r r` picker |

Per-project tasks go in `.zed/tasks.json` inside the project.

## Install

```bash
git clone https://github.com/KitsuneKode/zed-config.git ~/.config/zed
```

Zed reloads `settings.json`, `keymap.json` and `tasks.json` on save. After installing or removing extensions, restart Zed or run `zed: reload extensions`.

Extensions this config expects: `nvchad-theme`, `catppuccin`, `charmed-icons`. Optional: `material-icon-theme`, `react-typescript-snippets`, and the language extensions (codebook, dockerfile, git-firefly, html, lua, oxc, prisma, sql, toml).

If DankMono does not show up, the font files are in `~/.local/share/fonts` but fontconfig has not indexed them. Run `fc-cache -f`, check with `fc-list | grep -i dank`, then restart Zed.

## Validate

1. **JSONC parse**: the files allow comments and trailing commas, so do not use `jq`. From the repo root:

   ```bash
   for f in settings.json keymap.json tasks.json; do
     node -e "const fs=require('fs');new Function('return (\n'+fs.readFileSync(process.argv[1],'utf8')+'\n)')();console.log('ok',process.argv[1])" "$f" || exit 1
   done
   ```

2. **Logs**: `tail -n 50 ~/.local/share/zed/logs/Zed.log` (or `zed: open log`) and look for keymap or settings errors.
3. **Key contexts**: if a binding does nothing, run `dev: open key context view` with the cursor where you pressed it.
4. **Tasks**: every `task_name` in `keymap.json` must match a `label` in `tasks.json`.
