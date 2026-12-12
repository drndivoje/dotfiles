# Neovim Keymaps

Leader key: `Space`

---

## General

| Key | Mode | Action |
|-----|------|--------|
| `<Esc>` | Normal | Clear search highlight |
| `<leader>q` | Normal | Open diagnostic quickfix list |
| `<Esc><Esc>` | Terminal | Exit terminal mode |
| `<leader>wa` | Normal | Save all modified files |

### Window Navigation

| Key | Mode | Action |
|-----|------|--------|
| `<C-h>` | Normal | Focus left window |
| `<C-l>` | Normal | Focus right window |
| `<C-j>` | Normal | Focus lower window |
| `<C-k>` | Normal | Focus upper window |

### Splits

| Key | Mode | Action |
|-----|------|--------|
| `<leader>sv` | Normal | Split window vertically |
| `<leader>sh` | Normal | Split window horizontally |
| `<leader>sx` | Normal | Close current split |

### Tabs

| Key | Mode | Action |
|-----|------|--------|
| `<leader>tn` | Normal | New tab |
| `<leader>tc` | Normal | Close tab |
| `<leader>tl` | Normal | Next tab |
| `<leader>th` | Normal | Previous tab |

> Built-in `gt` / `gT` / `{N}gt` also switch tabs.

### Editing

| Key | Mode | Action |
|-----|------|--------|
| `J` | Visual | Move selected lines down |
| `K` | Visual | Move selected lines up |
| `<` | Visual | Indent left (keeps selection) |
| `>` | Visual | Indent right (keeps selection) |
| `<leader>d` | Normal | Duplicate line |
| `<leader>d` | Visual | Duplicate selected lines |

> **Note:** `<leader>d` is overridden to "Open diagnostic float" in LSP-attached buffers (see LSP section).

---

## Telescope

| Key | Mode | Action |
|-----|------|--------|
| `<leader>ff` | Normal | Find files |
| `<leader>fb` | Normal | Switch buffer |
| `<leader>gg` | Normal | Live grep |
| `<leader>fr` | Normal | Find LSP references |
| `<leader>fl` | Normal | Fuzzy find in current file |
| `<leader>gc` | Normal | Git branches |
| `<leader>gl` | Normal | Git commits |
| `<leader>qf` | Normal | Jump to quickfix item |
| `<leader>R` | Normal | Reopen last picker |

### Inside Telescope (buffer picker)

| Key | Action |
|-----|--------|
| `<C-d>` | Delete buffer |
| `<C-b>` | Scroll preview down |

---

## Neo-tree

| Key | Mode | Action |
|-----|------|--------|
| `<leader>e` | Normal | Reveal current file in tree |

### Inside Neo-tree

| Key | Action |
|-----|--------|
| `<Space>` | Toggle node |
| `<CR>` / double-click | Open file, cursor stays in the tree |
| `O` | Open file and jump to it |
| `<Esc>` | Cancel / close float |
| `P` | Toggle preview (float) |
| `l` | Focus preview |
| `s` | Open in vertical split |
| `S` | Open in horizontal split |
| `t` | Open in new tab |
| `w` | Open with window picker |
| `C` | Close node |
| `z` | Close all nodes |
| `a` / `n` | New file (end name with `/` for a directory) |
| `A` / `N` | New directory |
| `d` / `<Del>` | Delete (asks for confirmation) |
| `r` / `<F2>` | Rename |
| `b` | Rename basename |
| `y` | Copy to clipboard |
| `x` | Cut to clipboard |
| `p` | Paste from clipboard |
| `c` | Copy (with destination) |
| `m` | Move (with destination) |
| `q` | Close window |
| `R` | Refresh |
| `?` | Show help |
| `i` | Show file details |
| `<` / `>` | Previous / next source |

### Filesystem source

| Key | Action |
|-----|--------|
| `<BS>` | Navigate up |
| `.` | Set as root |
| `H` | Toggle hidden files |
| `/` | Fuzzy finder |
| `D` | Fuzzy finder (directories) |
| `f` | Filter |
| `<C-x>` | Clear filter |
| `[g` / `]g` | Prev / next git-modified file |
| `o` | Order by… menu |
| `oc/od/og/om/on/os/ot` | Order by created/diagnostics/git/modified/name/size/type |

### Git status source

| Key | Action |
|-----|--------|
| `ga` | Stage file |
| `gA` | Stage all |
| `gu` | Unstage file |
| `gU` | Undo last commit |
| `gr` | Revert file |
| `gc` | Commit |
| `gp` | Push |
| `gg` | Commit and push |

---

## LSP (active in LSP-attached buffers)

| Key | Mode | Action |
|-----|------|--------|
| `gd` | Normal | Go to definition |
| `gD` | Normal | Go to declaration |
| `gi` | Normal | Go to implementation |
| `gr` | Normal | Go to references |
| `K` | Normal | Hover documentation |
| `<leader>rn` | Normal | Rename symbol |
| `<leader>ca` | Normal / Visual | Code action |
| `<leader>cf` | Normal | Format file |
| `[d` | Normal | Previous diagnostic |
| `]d` | Normal | Next diagnostic |
| `<leader>d` | Normal | Open diagnostic float |

---

## Debugging (nvim-dap)

| Key | Mode | Action |
|-----|------|--------|
| `<F5>` | Normal | Start (attach) / continue |
| `<F6>` | Normal | Stop debugging |
| `<F7>` | Normal | Toggle debug UI |
| `<F10>` | Normal | Step over |
| `<F11>` | Normal | Step into |
| `<F12>` | Normal | Step out |
| `<leader>b` | Normal | Toggle breakpoint |
| `<leader>B` | Normal | Conditional breakpoint |
| `<leader>?` | Normal / Visual | Evaluate expression under cursor / selection |

> Kotlin: start the app with `./gradlew run --debug-jvm` (or `test --debug-jvm`), then press `<F5>` to attach on port 5005.
>
> Java: `<F5>` offers "Launch <MainClass>" for every main class, plus "Attach to JVM (localhost:5005)".

---

## Java (jdtls, active in Java buffers)

| Key | Mode | Action |
|-----|------|--------|
| `<leader>jt` | Normal | Debug nearest test method |
| `<leader>jT` | Normal | Debug whole test class |
| `<leader>jo` | Normal | Organize imports |
| `<leader>jv` | Normal / Visual | Extract variable |
| `<leader>jm` | Visual | Extract method |

> The LSP keys above (`gd`, `K`, `gr`, …) also work in Java, including into dependency and JDK classes (opens sources or decompiled code).

---

## Completion (nvim-cmp)

| Key | Mode | Action |
|-----|------|--------|
| `<C-Space>` / `<A-CR>` | Insert | Trigger completion |
| `<CR>` | Insert | Confirm selection |
| `<Tab>` | Insert / Select | Next item / expand snippet |
| `<S-Tab>` | Insert / Select | Previous item / jump back in snippet |
| `<C-d>` | Insert | Scroll docs up |
| `<C-f>` | Insert | Scroll docs down |

### Auto-pairs (nvim-autopairs, all languages)

| Key | Mode | Action |
|-----|------|--------|
| `(` `[` `{` `"` `'` `` ` `` | Insert | Insert the closing pair too |
| closing char | Insert | Jump over an auto-inserted closing char |
| `<BS>` | Insert | Delete both chars of an empty pair |
| `<CR>` | Insert | Between `{}`: open an indented block |
| `<M-e>` | Insert | Fast wrap: wrap the next word/expression in the pair |

> Accepting a function/method completion also inserts `(`.

---

## Git (gitsigns, active in git-tracked buffers)

### Navigation

| Key | Mode | Action |
|-----|------|--------|
| `]c` | Normal | Next git change / hunk |
| `[c` | Normal | Previous git change / hunk |

### Hunk actions

| Key | Mode | Action |
|-----|------|--------|
| `<leader>hs` | Normal / Visual | Stage hunk |
| `<leader>hr` | Normal / Visual | Reset hunk |
| `<leader>hS` | Normal | Stage entire buffer |
| `<leader>hu` | Normal | Undo stage hunk |
| `<leader>hR` | Normal | Reset entire buffer |
| `<leader>hp` | Normal | Preview hunk |
| `<leader>hb` | Normal | Blame current line |
| `<leader>hd` | Normal | Diff against index |
| `<leader>hD` | Normal | Diff against last commit |

### Toggles

| Key | Mode | Action |
|-----|------|--------|
| `<leader>tb` | Normal | Toggle inline git blame |
| `<leader>tD` | Normal | Toggle show deleted lines |
