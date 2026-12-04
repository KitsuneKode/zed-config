# Maintaining this repo

Rules for anyone, human or agent, editing this Zed config.

## Validation

- `settings.json`, `keymap.json` and `tasks.json` are JSONC (comments and trailing commas). Check them with the node parse loop in [README.md](README.md#validate). Do not run `jq` on them.
- Every `task_name` in `keymap.json` must match a `label` in `tasks.json` exactly.
- Every action in `keymap.json` must exist in Zed. Check against the upstream keymaps for the installed version (`assets/keymaps/default-linux.json`, `vim.json`, `linux/cursor.json` in the zed-industries/zed repo) or [zed.dev/docs/all-actions](https://zed.dev/docs/all-actions).
- In Zed contexts `>` binds loosest, so wrap `A > B` in parentheses when combining it with `||` or `&&`.
- After a change with Zed running, check `~/.local/share/zed/logs/Zed.log` for new keymap or settings errors.

## Docs must match the config

- `Keybinds.md`, `README.md`, `Tips.md` and `docs/` may only describe keys that exist in `keymap.json`, in the Cursor base keymap, or in Zed's stock vim keymap. Update them in the same commit as the keymap change.
- Keep the three layers: Ctrl keys follow Cursor/VS Code, `space` uses LazyVim names, vim motions stay stock.
- No em dashes in any doc.

## Scope

- Project-specific agent rules belong in each project's own `AGENTS.md`, not here. See `docs/examples/AGENTS.project.example.md`.
- Do not commit `.agents/` task state.
