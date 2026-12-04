# Keybindings

Three layers: Ctrl keys from `base_keymap: "Cursor"`, a `space` leader with LazyVim names, and stock Zed vim. Only the first two are written in `keymap.json`; the rest are Zed defaults.

Full built-in list: `zed: open default keymap`. Why a key does nothing: `dev: open key context view`.

## Ctrl layer (Cursor / VS Code)

From the Cursor base keymap and Zed's default keymap unless marked *custom*.

| Key | Where | Action |
|-----|-------|--------|
| `ctrl-p` | Anywhere | File finder |
| `ctrl-shift-p` | Anywhere | Command palette |
| `ctrl-shift-f` | Anywhere | Project search |
| `ctrl-shift-e` | Anywhere | Project panel |
| `ctrl-shift-g` | Anywhere | Git panel |
| `ctrl-shift-m` | Anywhere | Diagnostics |
| `ctrl-tab` | Anywhere | Tab switcher |
| `alt-ctrl-o` | Anywhere | Recent projects |
| `` ctrl-` `` | Anywhere | Toggle terminal |
| `ctrl-/` | Workspace, editor, terminal (*custom*) | Toggle terminal (same as Cursor, Devin, LazyVim) |
| `ctrl-/` | Agent panel | Model selector (Cursor base keymap) |
| `ctrl-i` | Insert mode, panels | Toggle agent panel focus |
| `ctrl-l` | Visual / insert mode, panels | Add selection to agent thread (editor) or toggle agent focus (elsewhere) |
| `ctrl-shift-l` | Editor | Add selection to agent thread |
| `ctrl-k` | Visual mode, terminal | Inline assist |
| `ctrl-x ctrl-a` | Insert mode (stock vim) | Inline assist |
| `ctrl-b` | Normal mode (*custom*) | Toggle left dock |
| `ctrl-s` | Normal (*custom*) | Save |
| `ctrl-s` | Insert / visual (*custom*) | Back to normal, then save |
| `ctrl-h` / `ctrl-j` / `ctrl-k` / `ctrl-l` | Vim normal mode, project / outline / git panel lists (*custom*) | Focus pane left / down / up / right |

In the agent panel (Cursor base keymap): `ctrl-l` / `ctrl-i` / `ctrl-w` close it, `ctrl-r` new thread, `ctrl-.` profile selector. Custom extras there: `ctrl-\` close, `ctrl-n` new thread, `ctrl-shift-h` thread history, `ctrl-alt-p` manage profiles.

Edit predictions: `tab` accepts (when no completion menu is open), `alt-l` accepts, `alt-k` or `ctrl-right` accepts one word, `alt-j` or `ctrl-down` accepts one line. Predictions show in insert mode, so `alt-j` / `alt-k` keep these meanings there and only move lines in normal and visual mode.

## Leader layer (`space`, vim normal and visual mode)

Pause after `space` and which-key shows this list.

### Files and search

| Key | Action |
|-----|--------|
| `space space` | File finder |
| `space f f` | File finder |
| `space f r` | Recent projects |
| `space /` | Project search |
| `space s g` | Project search |
| `space ,` | Tab switcher |
| `space e` | Project panel (focus; `space e` again inside the panel closes it) |
| `space f t` | New terminal (bottom dock) |
| `space f T` | New terminal in the center pane |

### Buffers and windows

| Key | Action |
|-----|--------|
| `space b d` | Close tab |
| `space b o` | Close other tabs |
| `space \|` | Split right |
| `space -` | Split down |

### Code

| Key | Action |
|-----|--------|
| `space c a` | Code actions |
| `space c r` | Rename symbol |
| `space c f` | Format |
| `space s s` | Symbols in file (outline) |
| `space s S` | Symbols in project |
| `space x x` | Diagnostics (multibuffer) |

### Git

| Key | Action |
|-----|--------|
| `space g g` | lazygit (task) |
| `space g s` | Git panel |
| `space g l` | Git graph |
| `space g d` | Project diff |
| `space g b` | Blame |
| `space g o` | Toggle diff hunks under the cursor |
| `space g e` | Expand all diff hunks |

### AI

| Key | Action |
|-----|--------|
| `space a a` | Agent panel (also closes it when the panel is focused outside the chat input) |
| `space a n` | New agent thread |
| `space a p` | Inline assist |
| `space a t` | Add selection to agent thread (works from visual mode) |

### Tasks

| Key | Action |
|-----|--------|
| `space r r` | Task picker (build, typecheck, lint, lazygit ...) |
| `space r d` | dev (bun) |
| `space r t` | test (bun) |

With no file open (empty pane): `space space`, `space f f`, `space f r`, `space /`, `space e`, `space a a` still work, and `:` opens the command palette.

## Vim extras

| Key | Mode | Action | Source |
|-----|------|--------|--------|
| `j k` | Insert | Back to normal mode | custom |
| `ctrl-d` / `ctrl-u` | Normal | Half page down / up, then centre | custom |
| `n` / `N` | Normal | Next / previous match, then centre | custom |
| `H` / `L` | Normal, visual | Previous / next tab | custom |
| `] b` / `[ b` | Normal | Next / previous tab | stock vim |
| `ctrl-w h/j/k/l` | Normal | Focus pane | stock vim |
| `ctrl-w v` / `ctrl-w s` | Normal | Split | stock vim |
| `:` | Normal | Vim command line (`:w`, `:42`, `:%s/a/b/`) | stock vim |
| `K` | Normal | Hover | stock vim |
| `J` | Normal | Join lines | stock vim |
| `J` / `K` | Visual | Move selected lines down / up (replaces visual join and hover) | custom |
| `alt-j` / `alt-k` | Normal, visual | Move line or selection down / up (LazyVim) | custom |
| `alt-down` / `alt-up` | Insert | Move line down / up | Cursor base |
| `g d` / `g r r` / `g r n` / `g r a` | Normal | Definition / references / rename / code action | stock vim |
| `] d` / `[ d` | Normal | Next / previous diagnostic | stock vim |
| `] c` / `[ c` | Normal | Next / previous git hunk | stock vim |
| `g c c` / `g c` | Normal / visual | Toggle comment | stock vim |

## Panels

### Project panel (focused, not renaming)

| Key | Action | Source |
|-----|--------|--------|
| `j` / `k`, `h` / `l` | Move, collapse / expand | stock vim |
| `-` | Select parent directory | stock vim |
| `a` / `A` | New file / new directory | custom |
| `r` / `d` | Rename / delete | custom |
| `x` / `y` / `p` | Cut / copy / paste | custom |
| `/` | Search inside the selected directory | custom |
| `V` / `H` | Open in vertical / horizontal split | custom |
| `q` / `escape` | Leave the panel | custom |
| `space e` | Close the panel | custom |
| `:` | Command palette | custom |

### Git panel

| Key | Action | Source |
|-----|--------|--------|
| `j` / `k` | Move | stock |
| `space` / `x` | Stage or unstage | stock |
| `q` | Leave the panel | custom |

### Git graph

| Key | Action |
|-----|--------|
| `q` / `escape` | Close the graph tab |

### Agent panel

| Key | Where | Action |
|-----|-------|--------|
| `q` / `space a a` | Thread view or sidebar, not the chat input | Close the panel |
| `ctrl-\` | Anywhere in the panel | Close the panel |
| `ctrl-n` / `ctrl-r` | Anywhere in the panel | New thread |
| `ctrl-shift-h` | Anywhere in the panel | Thread history |
| `ctrl-alt-p` | Anywhere in the panel | Manage profiles |
| `ctrl-/` | Anywhere in the panel | Model selector |

## Changed in this pass

| Old | New |
|-----|-----|
| `space a` | `space a a` |
| `space d` (diagnostics) | `space x x` |
| `space t t` / `space t f` (terminal) | `space f t` / `space f T` |
| `space g g` (git panel) | `space g s` |
| `space g l` (lazygit) | `space g g` |
| `space g h` (git graph) | `space g l` |
| `ctrl-h/j/k/l` in every context | Only vim normal mode and panel lists; terminal and insert mode get their usual keys back |

## Known trade-offs

- In normal mode `ctrl-k` and `ctrl-l` move between panes. For AI use visual mode (`ctrl-k` inline assist, `ctrl-l` add selection) or the leader (`space a p`, `space a t`).
- In insert mode `ctrl-k` is vim's digraph key, not inline assist. Use `ctrl-x ctrl-a` or leave insert mode first.
- `ctrl-b` toggles the left dock in normal mode, so it no longer pages up. Use `ctrl-u`.
- `j` in insert mode waits briefly to see if `k` follows (the `jk` escape).
