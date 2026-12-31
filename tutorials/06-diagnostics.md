# Read diagnostics

**Goal** — Find a problem, read the full message, and check that it clears. A diagnostic is a report about your code, such as an error, warning, hint, or informational message.

## Read a message without leaving the file

Press `Space cj` to reach the next problem, then `Space cl` (lowercase L) to open a popup at the cursor. If you are already on a marked line, just press `Space cl`. Move the cursor to dismiss the popup. Use `Space cd` when you want the searchable list instead.

## Try a temporary Lua error

Start in this config checkout with the [Lua language server installed](../README.md#language-tools). Open `nvim init.lua` with no unsaved edits. Leave the file unsaved throughout the exercise.

1. Press `G` to reach the last line, then `o` to open a line below it. Type `local = 1` and press `Esc`. Lua expects a variable name before the equals sign. Give the server a moment to report it.
2. Look for a sign beside the line and an underline in the code. Press `Space cl` to read the full message for the line. Move left with `h` to dismiss it while staying on the error line.
3. Press `gg` to go to the top, then `Space cj` to jump to the next diagnostic. Use `Space ck` for the previous one. Think of `j` for down and `k` for up. Press `zv` if a fold hides the line.
4. Press `Space ct` on the error. The message appears below the line without changing the file. Move up with `k`, then back with `j` to see it follow the cursor. Press `Space ct` again to turn it off. This setting applies to all files until you quit Neovim.
5. Press `Space cd` and preview the error in the file's diagnostic list. The preview shows the code even if you folded it in the source window. Press `Enter` to jump to it or `Esc` to cancel.
6. Back in the source, press `u` once to undo the added line. Check that the line is gone and wait for its diagnostic to disappear. Use `:q` to quit.

## In your own project

For several diagnostics, press `Space cd` once. Hold `Ctrl` and tap `j` or `k` to browse previews without leaving the list. Press `Enter` to open the selected report or `Esc` to cancel.

Press `Space cD` with uppercase D to search reports across the project. Type part of a filename or message, choose a result with `Enter`, and use `Ctrl-o` to jump back. The picker only lists problems already reported to Neovim. Some servers check just the files you open.

For a possible fix, put the cursor on the underlined code and try `Space ca` if the server offers code actions. Press `Esc` to leave the menu without applying a change.

**Missing shortcuts?** Pause after `Space c` in a source file. If the diagnostic shortcuts are absent, check `:checkhealth vim.lsp` for an attached server.

**Where it comes from** — Neovim provides the signs, underlines, message window, and the original jumps (`]d` for next, `[d` for previous). The [language config](../lua/fletcher/plugins/languages.lua) adds the `Space c` shortcuts and uses Snacks for both diagnostic pickers.

**Repeat** — Introduce the temporary error again, find it with `Space cj` from the top of the file, toggle its message on and off with `Space ct`, and undo the edit.

[All lessons](README.md) · [Back to handoff](05-handoff.md) · [Next — Ask a mentor](07-mentor.md)
