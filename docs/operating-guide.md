# How to operate this config

Day-to-day reference. Zed reloads the config files on save; restart Zed after changing extensions.

## Layout

| Side | Panel | Open with |
|------|-------|-----------|
| Left | Project panel, outline panel, git panel, agent threads sidebar | `space e`, `space g s`, `ctrl-b` (toggle left dock) |
| Center | Editors | |
| Right | Agent panel | `space a a`, `ctrl-i` |
| Bottom | Terminal | `ctrl-/` or `` ctrl-` `` |

Move between panes with `ctrl-h/j/k/l` in vim normal mode (or `ctrl-w h/j/k/l`).

## Daily flow

1. **Open**: `space space` or `ctrl-p` for files, `space f r` for recent projects.
2. **Search the project**: `space /` (or `space s g`). Results open as an editable multibuffer.
3. **Edit**: vim as usual. `jk` leaves insert mode, `ctrl-s` saves from any mode.
4. **Errors**: `] d` / `[ d` in the file, `space x x` for every diagnostic in one multibuffer.
5. **Code**: `space c a` code action, `space c r` rename, `space c f` format, `space s s` symbols.
6. **Run**: `space r d` dev server, `space r t` tests, `space r r` for the rest (build, typecheck, lint).
7. **AI**: select in visual mode and press `ctrl-k` for a small edit (or `space a p`). `space a a` opens the agent panel, `space a t` (or `ctrl-l` in visual mode) sends the selection to the thread.
8. **Git**: `space g s` git panel to stage and commit, `space g d` project diff, `space g l` git graph, `space g g` lazygit for rebases and stashes.
9. **Anything else**: `ctrl-shift-p` command palette. `:` is the vim command line.

## AI keys

| Key | Job |
|-----|-----|
| `ctrl-k` (visual mode, terminal), `space a p`, `ctrl-x ctrl-a` (insert) | Inline assist |
| `space a a`, `ctrl-i` | Agent panel |
| `space a n` | New thread |
| `space a t`, `ctrl-l` (visual mode), `ctrl-shift-l` | Add selection to the thread |
| `tab`, `alt-l` | Accept edit prediction |

`ctrl-k` and `ctrl-l` move panes in normal mode, so use visual mode or the leader for AI there.

## Agent setup

- External agent server: `devin` (from the registry). Zed's own agent and models are also available in the panel.
- Inline assist uses `opencode` / `go/deepseek-v4-pro`.
- Tool permissions: the default is `confirm`, but terminal, edit_file, write_file, create_directory, copy_path, fetch, search_web, skill and the context7 MCP tools are set to `allow`. `move_path` and any unlisted tool ask first.
- Sandbox: `allow_unsandboxed: true`, with write access to `~/.npm` and network access to GitHub and the npm registry.

Because most tools run without asking, review the diff before you keep it and commit before large agent runs so you can roll back.

## Tasks

| Key | Runs |
|-----|------|
| `space g g` | lazygit (new terminal, closes on success) |
| `space r d` | `bun run dev` (own terminal, stays open) |
| `space r t` | `bun run test` |
| `space r r` | Picker: build, typecheck, lint, lazygit, dev, test |

The Bun scripts must exist in the project's `package.json`. For other stacks add `.zed/tasks.json` in the project.

## Settings worth knowing

| Setting | Effect |
|---------|--------|
| `show_edit_predictions: true` | Ghost-text predictions on, data collection off |
| `format_on_save` | Not set, so Zed's default applies (format on save is on) |
| `soft_wrap: editor_width` | Long lines wrap at the window edge |
| Minimap | `show: auto`, thumb always visible |
| Scrollbar | Vertical hidden, horizontal shown |
| `inlay_hints`, `code_lens`, inline diagnostics | On |
| `sticky_scroll`, `colorize_brackets` | On |
| Terminal | DankMono 17, bar cursor, blinking |

## Native features without a custom key

| Want | How |
|------|-----|
| Go to definition / references | `g d` / `g r r` (stock vim) |
| Next / previous git hunk | `] c` / `[ c` |
| Restore a hunk | `d p` (stock vim) |
| Outline panel | `ctrl-shift-b` |
| Debug panel | `ctrl-shift-d` |

## Troubleshooting

- Binding does nothing: `dev: open key context view` at the cursor.
- Parse or keymap errors: `tail -n 50 ~/.local/share/zed/logs/Zed.log`.
- Task not found: the `label` in `tasks.json` must match the `task_name` in `keymap.json` exactly.
- DankMono missing: `fc-cache -f`, then restart Zed.

See also: [Keybinds.md](../Keybinds.md), [workflow.md](workflow.md), [cross-editor.md](cross-editor.md).
