# Neovim goals

I use a terminal alongside T3 Code or another agent app or CLI. Usually one orchestrator works in a checkout while I switch to another assignment. I may open Neovim only after the work finishes.

## What I want

- **Local review.** Skim a large change as easily as scrolling a GitHub PR, whether the agent committed everything, some of it, or nothing. Jump to an interesting file and back without tracking review progress.
- **Workspace.** Start in a file explorer where I launched Neovim and search the whole checkout. Use one instance per project or worktree and switch through my terminal or OS.
- **Navigation.** Toggle a sidebar, find files and code, and search just the lines changed in Git. Use the same frequent shortcuts on a standard laptop and the main layer of my 56-key Iris CE. Make it easy to retrace my steps.
- **External file synchronization.** Refresh clean files quietly. If edits conflict, let me easily accept the agent's version or inspect my unsaved work first.
- **Learning.** Ask a mentor about diagnostics, code and project conventions inside Neovim. Choose the depth of explanation and when to move from discussion to edits.
- **Agent handoff.** Share precise code references with whichever tool I'm using. Optionally collect review comments and paste them into one follow-up request.
- **Verification.** Keep running commands in my terminal. Let me choose how much code to inspect after running tests or trying the app.
- **Diagnostics.** Spot problems while reading code, see the full message on a line, and jump between reports without leaving the editor.
- **Everyday editing.** Read Lua, Go, Rust, TypeScript/JavaScript, and Python side by side and get an overview of unfamiliar files. Keep editing comfortable across Linux, macOS, and Windows.

## Getting started

Run `nvim` to browse the launch directory, or `nvim <file>` to open a file directly. Project searches use the enclosing worktree.

New to Neovim? Follow the [short practice tutorials](tutorials/README.md) alongside your terminal. Start with [your first five minutes](tutorials/01-basics.md) or [review one commit](tutorials/04-review.md#practice-on-one-commit) without needing an open PR.

## Shortcut guide

In Normal mode, tap and release `Space` and pause for WhichKey. On my Iris CE, holding Space activates the symbol layer. Press a group letter to see the next keys, or use `Space ?` to search mappings by description. For example, press `Space`, then `w`, then `v` to create a vertical split. Review and language shortcuts appear in the relevant buffers.

### Windows, buffers, and tabs

A **window** is a pane, a **buffer** holds a file, and a **tab** holds a window layout. The bar at the top lists buffers. Use `Space bn` to move through those files.

| Keys | Action |
| --- | --- |
| `Space wh`, `Space wj`, `Space wk`, `Space wl` | Focus the pane to the left, below, above, or right |
| `Space wp` | Return to the previous pane |
| `Space wv`, `Space ws` | Split vertically or horizontally |
| `Space we` or `Space w=` | Equalize pane sizes |
| `Space wc` | Close the current pane |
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

Reopen Neovim after setup. Install the toolchains your projects use separately. Use `gd` for definitions, `grr` for references, `K` for hover, `gra` for code actions, and `Space cj` or `Space ck` for diagnostics. Completion uses server triggers. Press `Ctrl-x Ctrl-o` to request suggestions manually and `Ctrl-y` to accept.

Press `Space c` and pause for the **Code** menu. Shortcuts depend on the servers attached to this buffer. When the last one disconnects, `gd` and `gD` return to their built-in declaration searches. `Space fs` still lists symbols when a Tree-sitter parser is available.

Definitions, declarations, type definitions, references, and calls jump directly to a single result. Use `Ctrl-o` to go back. Multiple results open a preview picker. Use `Ctrl-v`, `Ctrl-s`, or `Ctrl-t` to open a result in a vertical split, horizontal split, or tab.

| Keys | Action |
| --- | --- |
| `gd`, `gD`, `gy` | Go to definition, declaration, or type definition |
| `Space cr` | Find references to the symbol under the cursor |
| `Space ci`, `Space co` | Find callers of this function, or the functions it calls |
| `Space cs`, `Space cS` | Find symbols in this buffer or the workspace (LSP) |
| `Space ca`, `Space cn` | Show code actions for the cursor or selection, or rename a symbol in Normal mode |
| `Space cf` | Format the buffer in Normal mode or a character or line selection in Visual mode, depending on server support |

Neovim's defaults remain available for implementations (`gri`), rename (`grn`), code actions (`gra`), code lenses (`grx`), and document symbols (`gO`).

### Diagnostics

Source files open expanded. Use `zM` for a folded overview, `za` to toggle one fold, or `zR` to expand everything. Picker previews keep the code visible even when you fold the source.

To read a message **in the file**, press `Space cj` to reach the next diagnostic or move anywhere on a marked line. Press `Space cl` (lowercase L) for a popup with the full message. Move the cursor to dismiss it. Try the [short diagnostics exercise](tutorials/06-diagnostics.md).

| Keys | Action |
| --- | --- |
| `Space cj`, `Space ck` | Jump to the next or previous diagnostic in this buffer (native `]d`, `[d` also work) |
| `Space cl` | Read full messages on this line, including their sources when available |
| `Space ct` | Toggle messages below the cursor line across this Neovim session (off at startup) |
| `Space cd`, `Space cD` | Preview diagnostics for this buffer or the project (uppercase D) |

To skim several reports, open `Space cd` once and move through previews with `Ctrl-j` and `Ctrl-k`. Press `Enter` to jump or `Esc` to cancel.

The project picker shows reports Neovim already has for the worktree. An empty list doesn't guarantee the whole project passed its checks.

## Ask a mentor

Start with the [mentor tutorial](tutorials/07-mentor.md). OpenCode is the default for new chats. The [mentor prompt](prompts/mentor.md) is read each time you start one. Add `quick` or `deep` to a question to adjust the answer.

| Keys | Action |
| --- | --- |
| `Space am` | Choose OpenCode, Codex or Claude Code for new mentor chats in this Neovim session |
| `Space aq` | Draft a question about the current line or Visual selection |
| `Space ae` | Draft an explanation request for the current line and its diagnostics |
| `Space ax`, `Space ab` | Explain a function or selection, or compare code with project practices |
| `Space at` | Hide or reopen the last chat, or start one without a snippet |
| `Space ao` | In a mentor chat, inspect or change the agent's model and mode |

Each draft opens a new CodeCompanion chat on the right and starts the selected agent in the project. Review the text before sending with `Esc` then `Enter`. Continue in that chat for follow-ups. The agent can inspect other project files. Only use it in projects you trust and are allowed to share.

The config requests Plan for OpenCode and Claude Code and Read-only for Codex. Check the active mode with `Space ao` because agents can fall back to their own defaults. For edits, select an edit-capable mode and explicitly ask for a change. CodeCompanion shows permission requests the agent sends. Agents can act without a prompt within their own permissions.

### Mentor setup

Install and authenticate the agents you want to use. OpenCode includes `opencode acp`. For Codex (ChatGPT login) and Claude Code, install their Agent Client Protocol adapters with npm and keep the executables on Neovim's PATH.

```sh
npm install -g @agentclientprotocol/codex-acp @agentclientprotocol/claude-agent-acp
```

Keep credentials outside the config. See [CodeCompanion agent setup](https://codecompanion.olimorris.dev/configuration/adapters-acp) for authentication options. Use `:checkhealth codecompanion` to troubleshoot.

## Review and handoff

Start with `Space gg`. The review groups committed branch changes, staged edits, unstaged edits, and untracked text files in one scrollable view. A file can appear in multiple sections. Without a known remote default branch, this opens local changes. Use `Space gc` to specify a base.

| Keys | Action |
| --- | --- |
| `Space gl`, `Space gb` | Review local changes or only branch commits |
| `Space gf`, `Space gs` | Find files or search added and removed lines in a unified review |
| `:copen`, `:cclose` | Show or hide the review file list in quickfix |
| `Space gj`, `Space gk` | Next or previous review hunk (also `]c`, `[c`) |
| `Enter` | Open source from a review |
| `Space ap`, `Space al` | Copy a path or a reference to the current line or selection |
| `Space aa` | Add a Markdown comment for the current line or selection |
| `Space an`, `Space ay` | Edit or copy all notes |

In a unified review, select lines on one side of one hunk. References to deletions are marked `(old)`. Press `Esc` then `q` to hide the notes. Notes stay in memory across reviews in this instance and disappear when Neovim exits. Copy them before quitting and clear the notes buffer with `ggdG` between tasks.

## Routine maintenance

[Plugin declarations](lua/fletcher/plugins/init.lua) control what loads. [nvim-pack-lock.json](nvim-pack-lock.json) records plugin revisions. Keep both in Git. Mason tools and Tree-sitter parsers are installed separately. See [Language tools](#language-tools) and [Mentor setup](#mentor-setup) when setting up another machine.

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

Headless checks cover startup and shortcut registration. These workflows still need hands-on feedback after restarting Neovim.

1. Follow [Read diagnostics](tutorials/06-diagnostics.md). Check that `Space ct` follows the cursor and that `Space cd` reveals a diagnostic inside a folded function.
2. In a checkout you can share, follow [Ask a mentor](tutorials/07-mentor.md). Use `Space am` before each new chat to try your installed providers. Check authentication, the active mode with `Space ao`, and whether `Space ae` includes the unsaved line. Try a follow-up before changing the [teaching prompt](prompts/mentor.md).
3. Try [review and handoff](tutorials/05-handoff.md) on both keyboards. Navigate hunks with `Space gj` and `Space gk`, add a note with `Space aa`, and copy the notes with `Space ay`.

For the next change, describe one thing that got in the way and the behavior you want. Update the goal here and the matching requirement when it changes. Prefer existing defaults, update the shortcut guide and [practice tutorials](tutorials/README.md) when workflows change, and follow the [implementation checks](REQUIREMENTS.md#implementation-checks). Leave automatic formatting, automatic pairing, and persistent review tracking for a concrete need.
