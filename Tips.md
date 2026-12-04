# Zed Tips & Tricks

> Tricks and non-obvious behaviors for this vim setup.
> See `Keybinds.md` (bindings) and `docs/workflow.md` (daily and agent flow).

---

## Multibuffer: edit across files at once

Zed's most unique feature. Search results open as a **live editable buffer**.

1. `space s g` or `space /` to search the project
2. Results show as excerpts from every matching file
3. Edit directly; saving writes the real files

**Power moves in a multibuffer:**
- `g c c` to bulk comment or uncomment across excerpts
- `g a` selects all matches of the word under the cursor (multi-cursor)
- `g space` (or `alt-enter`) opens the excerpt under the cursor in its own file
- Use it for refactoring: search a function name, edit it everywhere inline
- `space x x` opens all diagnostics the same way

---

## Agent context

Type `@` in the agent chat to attach context: files, symbols, earlier threads, rules or fetched URLs. The exact list depends on the agent; the external `devin` agent may also offer its own `/` commands.

**Workflow:** select the code in visual mode, `space a t` (or `ctrl-l`) to add it to the thread, then describe the fix. No manual copying.

When the agent edits files, `ctrl-enter` keeps all changes and `ctrl-backspace` rejects them in the diff view (Cursor base keymap).

---

## Inline assist tips

- Select a block in visual mode, then `ctrl-k`: the assistant edits only that selection
- In normal mode use `space a p` (`ctrl-k` moves panes there)
- In insert mode use `ctrl-x ctrl-a` (`ctrl-k` is the vim digraph key there)
- In the terminal, `ctrl-k` opens a prompt bar: describe the command you need and it writes it
- With several assists open, `ctrl-[` / `ctrl-]` cycle between them

---

## Vim tricks you might miss

### `cx`: exchange two regions
```
cx iw    → mark first word (cursor stays)
cx iw    → on second word → they swap positions
cxc      → clear a pending exchange
```
Works with any motion: `cx i(`, `cx as`, etc. No register juggling.

### `gR`: replace with register (paste without losing the clipboard)
```
yiw           → yank word A
viw gR        → replace word B with A, clipboard still has A
viw gR        → replace word C too
```
Normal `p` in visual would overwrite your clipboard. `gR` doesn't.

### `g c`: comment as an operator
```
g c c         → toggle comment current line
g c j         → comment current + next line
g c i f       → comment inside function
v i f g c     → visual select function → comment
```

### Visual block = multi-cursor on columns
```
ctrl-v        → enter visual block
j j j         → select 3 lines
I             → insert at start of each line
A             → append at end of each line
```
Use for: adding prefixes, aligning assignments, bulk editing structured data.

### Marks: instant bookmarks within a session
```
m a           → set mark 'a' at cursor
' a           → jump to mark 'a'
' '           → jump back to last position (before last jump)
' .           → last edit location
```
Best use: `m a` at a reference location, go explore, `' a` to return.

### `*` and `#`: search the current word
```
*             → search forward for word under cursor
#             → search backward
```
Then `n` / `N` to navigate (this config recentres after each jump). Combine with `g a` for a multi-cursor rename.

### `%`: jump between matching brackets
Works on `()`, `[]`, `{}`, and HTML tags.

### `g ;` / `g ,`: jump through change history
Go back to where you were last editing without using marks.

### `ctrl-o` / `ctrl-i`: jump list
Back and forward through jumps, across files.

---

## Git panel (native, faster than lazygit for daily work)

- **Stage hunks, not whole files**: in the gutter, click the coloured bar next to a change to stage just that hunk
- **Inline blame**: on by default; hover the blame text for the full commit message. `space g b` opens full blame
- `] c` / `[ c` jump between hunks without leaving the editor
- `d p` restores (reverts) the hunk under the cursor
- `d o` toggles the inline diff for the hunk, `space g e` expands all hunks
- `d u` stages the hunk and moves to the next one
- `space g s` (or `:G`) opens the git panel; inside it `space` or `x` stages, `q` leaves

**Workflow for quick commits:**
1. `] c` to review each change
2. `d p` to discard junk hunks
3. `space g s` to stage and commit in the panel
4. Save lazygit (`space g g`) for rebases, stashes and complex history

---

## Per-project config: `.zed/` folder

Create in any project root:

```
my-project/
  .zed/
    settings.json   ← project overrides
    tasks.json      ← project-specific tasks
```

**Example `.zed/settings.json`:**
```json
{
  "tab_size": 4,
  "hard_tabs": true,
  "formatter": "prettier",
  "soft_wrap": "none",
  "languages": {
    "Python": { "tab_size": 4 }
  }
}
```

**Example `.zed/tasks.json`:**
```json
[
  { "label": "dev", "command": "cargo watch -x run", "use_new_terminal": true }
]
```

Commit `.zed/` to the repo so teammates get the same config automatically.

---

## Edit predictions (AI ghost text, enabled in this config)

| Key | Action |
|-----|--------|
| `tab` | Accept full prediction (when no completion menu is open) |
| `alt-l` | Accept full prediction (always works) |
| `alt-k` or `ctrl-right` | Accept one word |
| `alt-j` or `ctrl-down` | Accept one line |
| `escape` | Leave insert mode, which dismisses it |

**When it shines:**
- After making a change, it predicts the *next* logical edit nearby
- Writing repetitive code (array entries, object keys, similar functions)
- It understands the edit you just made, not only the text before the cursor

**Tip:** to turn predictions off for one language, add `"show_edit_predictions": false` under that language in `languages` in `settings.json`.

---

## SSH remote development

```bash
zed ssh://user@hostname
zed ssh://user@hostname/path/to/project
```

Full editor on the remote: LSP, file tree, terminal, AI and git all work.
No extension, no port forwarding, no VS Code server setup.

---

## Collaboration (pair programming)

`ctrl-shift-p` → `collab: share project`

- Generates a join link
- Anyone with Zed can join, see your cursor, edit live
- Shared terminal included
- Works on real files

---

## Project panel tips (neo-tree style)

- `/` in the panel searches inside the selected directory
- `-` goes up to the parent directory
- `space e` from anywhere focuses the panel; `space e` inside it closes it
- `a` / `A` new file / directory, `r` rename, `d` delete
- The panel respects `.gitignore` automatically

---

## Useful ex commands (vim `:` mode)

| Command | Action |
|---------|--------|
| `:E` or `:Explore` | Open project panel |
| `:G` or `:Git` | Open git panel |
| `:AI` | Open agent panel |
| `:term` | Toggle terminal |
| `:vs` / `:sp` | Vertical / horizontal split |
| `:<number>` | Jump to line number |
| `:%s/foo/bar/g` | Substitute |
| `:sort` | Sort selected lines |
| `:join` or `:j` | Join lines |

---

## Which-key (enabled)

Press `space` in normal mode and wait 300 ms: a popup shows all leader bindings.
Same works for `]`, `[`, `g`, `z`: press and pause to see what's available.
Great for discovering Zed's built-in vim defaults you haven't memorized yet.

---

## Things worth exploring later

- **Jupyter notebooks**: Zed supports `.ipynb` if you work with Python or data
- **Debugger**: built-in debug adapter support, `ctrl-shift-d` opens the debug panel
- **Extensions page**: check monthly, the ecosystem is growing fast
- **`zed .`** from a terminal opens the current directory
- **Multiple project roots**: drag a second folder into the project panel for monorepo work
- **`ctrl-shift-p` → `dev: open key context view`** shows the active contexts at the cursor, useful when a keybinding isn't working
