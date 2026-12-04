# Recommended workflow

## Daily editing

1. **Find**: `space space` (files), `space /` (project search), `space s s` (symbols in file).
2. **Navigate code**: vim motions, `K` hover, `g d` definition, `g r r` references, `] d` / `[ d` diagnostics.
3. **Refactor in one file**: `space c r` rename, `space c a` code action, or select in visual mode and `ctrl-k` for an inline AI edit.
4. **Multi-file work**: `space a a` agent panel; send context with `space a t` (or `ctrl-l` in visual mode).
5. **Run the project**: `space r d` dev, `space r t` test, `space r r` for build, typecheck and lint.
6. **Review git**: `space g s` git panel, `space g d` project diff, `space g g` lazygit for history work.
7. **Everything else**: `ctrl-shift-p` command palette.

## Agent workflow

1. **Commit first** so the agent's changes are easy to review and revert.
2. **Scope context**: a selection (`space a t`), a file, or terminal output.
3. **Ask for a bounded change**: one feature or fix per thread.
4. **Review diffs**: most tools are set to `allow` (terminal, edit, write, fetch), so the review happens on the diff, not on each tool call. `move_path` and unlisted tools still ask.
5. **Verify**: `space r t` after real edits, plus `space r r` for typecheck or lint.
6. **Iterate**: paste failures back into the thread.
7. **Revert if needed**: git panel (`space g s`) or lazygit (`space g g`).

## When to use what

| Goal | Use |
|------|-----|
| Rename / format / code action | `space c r` / `space c f` / `space c a` |
| All errors in the project | `space x x` (multibuffer) |
| Find references | `g r r` (stock vim) |
| Long-running dev server | `space r d` (own terminal) |
| Git graph / blame | `space g l` / `space g b` |
| Quick shell | `ctrl-/` toggles the terminal |
| Project-specific agent rules | The project's own `AGENTS.md`, not this config |

## After editing this config

1. Run the JSONC parse check from the README.
2. `tail -n 50 ~/.local/share/zed/logs/Zed.log` for keymap or settings errors.
3. `dev: open key context view` on any binding that misbehaves.
4. Update `Keybinds.md` in the same commit.
