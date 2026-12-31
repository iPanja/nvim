# Neovim goals

I use a terminal alongside T3 Code or another agent app or CLI. Usually one orchestrator works in a checkout while I switch to another assignment. I may open Neovim only after the work finishes.

## What I want

- **Local review.** Skim a large change as easily as scrolling a GitHub PR, whether the agent committed everything, some of it, or nothing. Jump to an interesting file and back without tracking review progress.
- **Workspace.** Start in a file explorer where I launched Neovim and search the whole checkout. Use one instance per project or worktree and switch through my terminal or OS.
- **Navigation.** Toggle a sidebar, find files and code, and search just the lines changed in Git. Keep the shortcuts easy to learn and make it easy to retrace my steps.
- **External file synchronization.** Refresh clean files quietly. If edits conflict, let me easily accept the agent's version or inspect my unsaved work first.
- **Agent handoff.** Share precise code references with whichever tool I'm using. Optionally collect review comments and paste them into one follow-up request.
- **Verification.** Keep running commands in my terminal. Let me choose how much code to inspect after running tests or trying the app.
- **Everyday editing.** Read Lua, Go, Rust, TypeScript/JavaScript, and Python side by side and get an overview of unfamiliar files. Keep editing comfortable across Linux, macOS, and Windows.

## Getting started

Run `nvim` to browse the launch directory, or `nvim <file>` to open a file directly. Project searches use the enclosing worktree.

New to Neovim? Follow the [short practice tutorials](tutorials/README.md) alongside your terminal. Start with [your first five minutes](tutorials/01-basics.md) or [review one commit](tutorials/04-review.md#practice-on-one-commit) without needing an open PR.

## Shortcut guide

In Normal mode, press `Space` and pause for WhichKey. Press a group letter to see the next keys, or use `Space ?` to search mappings by description. For example, press `Space`, then `w`, then `v` to create a vertical split. Review and language shortcuts appear in the relevant buffers.

### Windows, buffers, and tabs

A **window** is a pane, a **buffer** holds a file, and a **tab** holds a window layout. The bar at the top lists buffers. Use `Space bn` to move through those files.

| Keys | Action |
| --- | --- |
| `Space wh`, `Space wj`, `Space wk`, `Space wl` | Focus the pane to the left, below, above, or right |
| `Space wp` | Return to the previous pane |
| `Space wv`, `Space ws` | Split vertically or horizontally |
| `Space w=`, `Space wc` | Equalize pane sizes or close the current pane |
| `Space bn`, `Space bp` | Next or previous buffer |
| `Space bb`, `Space bd` | Switch to the alternate buffer or close the current buffer while keeping the splits |
| `Space tn`, `Space tp` | Next or previous tab |
| `Space tt`, `Space tc` | Create or close a tab |
| `Ctrl-o`, `Ctrl-i` | Jump back or forward through visited locations |

### Explorer and search

| Keys | Action |
| --- | --- |
| `Space e` | Toggle the explorer. Use `I` there to toggle ignored files. |
| `Space ff`, `Space fg`, `Space fw` | Find files, search text, or search the word under the cursor |
| `Space fb`, `Space fr` | Browse open buffers or recent files |
| `Space fl`, `Space fs`, `Space fp` | Find lines or symbols in this buffer, or resume a search |
| `za`, `zR`, `zM` | Toggle one fold, expand all, or collapse all |
| `Space r` | Check for external edits |

In the explorer, use `h` to collapse a directory, `l` or `Enter` to open an item, `Backspace` to go up, and `H` to toggle hidden files. The `FletcherExplorerFile` highlight in [ui.lua](lua/fletcher/plugins/ui.lua) controls filename contrast across themes.

Visible files without unsaved edits refresh automatically. In Normal mode, Neovim also checks them once a second, even when you stay in the same pane. Use `Space r` to check all loaded files immediately.

If a file changes while you have unsaved edits, keep the buffer to inspect it with `:DiffOrig`. Use `:edit!` only when you want to discard your edits and reload the file on disk.

## Language tools

On a new machine, start Neovim 0.12+ with Git, ripgrep, a Nerd Font, Node.js, npm, curl, tar, and a C compiler available. Let `vim.pack` install the locked plugins. Run these commands once, waiting for Mason to finish before installing parsers.

```vim
:MasonInstall lua-language-server gopls rust-analyzer typescript-language-server pyright tree-sitter-cli
:TSInstall go rust javascript typescript tsx python
```

Reopen Neovim after setup. Install the toolchains your projects use separately. Use `gd` for definitions, `grr` for references, `K` for hover, `gra` for code actions, and `[d` or `]d` for diagnostics. Completion uses server triggers. Press `Ctrl-x Ctrl-o` to request suggestions manually and `Ctrl-y` to accept.

Press `Space c` and pause for the **Code** menu. Shortcuts depend on the servers attached to this buffer. When the last one disconnects, `gd` and `gD` return to their built-in declaration searches. `Space fs` still lists symbols when a Tree-sitter parser is available.

Definitions, declarations, type definitions, references, and calls jump directly to a single result. Use `Ctrl-o` to go back. Multiple results open a preview picker. Use `Ctrl-v`, `Ctrl-s`, or `Ctrl-t` to open a result in a vertical split, horizontal split, or tab.

| Keys | Action |
| --- | --- |
| `gd`, `gD`, `gy` | Go to definition, declaration, or type definition |
| `Space cr` | Find references to the symbol under the cursor |
| `Space ci`, `Space co` | Find callers of this function, or the functions it calls |
| `Space cs`, `Space cS` | Find symbols in this buffer or the workspace (LSP) |
| `Space cd` | List diagnostics in this buffer |
| `Space ca`, `Space cn` | Show code actions for the cursor or selection, or rename a symbol in Normal mode |
| `Space cf` | Format the buffer in Normal mode or a character or line selection in Visual mode, depending on server support |

Neovim's defaults remain available for implementations (`gri`), rename (`grn`), code actions (`gra`), code lenses (`grx`), and document symbols (`gO`).

## Review and handoff

Start with `Space gg`. The review groups committed branch changes, staged edits, unstaged edits, and untracked text files in one scrollable view. A file can appear in multiple sections. Without a known remote default branch, this opens local changes. Use `Space gc` to specify a base.

| Keys | Action |
| --- | --- |
| `Space gl`, `Space gb` | Review local changes or only branch commits |
| `Space gf`, `Space gs` | Find files or search added and removed lines in a unified review |
| `:copen`, `:cclose` | Show or hide the review file list in quickfix |
| `[c`, `]c`, `Enter` | Move by hunk or open source from a review |
| `Space ap`, `Space al` | Copy a path or a reference to the current line or selection |
| `Space aa` | Add a Markdown comment for the current line or selection |
| `Space an`, `Space ay` | Edit or copy all notes |

In a unified review, select lines on one side of one hunk. References to deletions are marked `(old)`. Press `Esc` then `q` to hide the notes. Notes stay in memory across reviews in this instance and disappear when Neovim exits. Copy them before quitting and clear the notes buffer with `ggdG` between tasks.

## Routine maintenance

[Plugin declarations](lua/fletcher/plugins/init.lua) control what loads. [nvim-pack-lock.json](nvim-pack-lock.json) records plugin revisions. Keep both in Git. Mason tools and Tree-sitter parsers are installed separately. See [Language tools](#language-tools) when setting up another machine.

Run these commands inside Neovim. The Lua commands work on 0.12 and newer.

| Task | Command |
| --- | --- |
| Review plugin updates | `:lua vim.pack.update()` |
| Update one plugin | `:lua vim.pack.update({ "snacks.nvim" })` |
| Apply the revisions in the lockfile | `:lua vim.pack.update(nil, { target = "lockfile" })` |
| List installed plugins and their active status | `:lua vim.print(vim.pack.get())` |
| Update Tree-sitter parsers after updating the plugin | `:TSUpdate` |
| Manage language servers and tools | `:Mason` |
| Diagnose startup or language issues | `:checkhealth vim.pack` or `:checkhealth vim.lsp` |

In the plugin update preview, use `:write` to apply or `:quit` to cancel. Restart Neovim after applying changes. Review the lockfile diff before committing.

### Restore or regenerate the lockfile

- **After pulling changes or rolling back**, keep the desired lockfile, restart Neovim, then apply the locked revisions using the command above. For a rollback, recover the known-good lockfile from Git or a backup first.
- **To regenerate from installed plugins**, close all Neovim instances, rename `nvim-pack-lock.json` to `nvim-pack-lock.json.bak` in the config root, then start `nvim` normally. Allow any missing plugins to install. Compare the generated file with the backup using `git diff --no-index -- nvim-pack-lock.json.bak nvim-pack-lock.json`. Keep the backup until you've verified the result. Missing plugins may resolve to newer revisions.
- **To retire a plugin**, remove its declaration and setup code, restart, and verify it is inactive in `vim.pack.get()`. Run `:lua vim.pack.del({ "plugin-name" })` with its exact name to remove the local installation and lock entry. An inactive plugin left on disk can reappear during regeneration.

For more details, see `:help vim.pack` or the [Neovim package guide](https://neovim.io/doc/user/pack/).

## Where to pick up next

All six sections of [REQUIREMENTS.md](REQUIREMENTS.md) have an initial implementation. Start with a real task. Try `Space gg` in a project with commits, search changes with `Space gs`, add a note with `Space aa`, and copy the feedback with `Space ay`. Check whether the folding and explorer contrast help you read the code. These interactions still need hands-on feedback.

For the next change, describe one thing that got in the way and the behavior you want. Update the goal here and the matching requirement when it changes. Prefer existing defaults, update the shortcut guide and [practice tutorials](tutorials/README.md) when workflows change, and follow the [implementation checks](REQUIREMENTS.md#implementation-checks). Leave automatic formatting, automatic pairing, and persistent review tracking for a concrete need.
