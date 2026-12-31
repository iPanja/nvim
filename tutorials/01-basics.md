# First five minutes

**Goal** — Move, edit, undo, and leave without touching a project file.

## Practice in an empty buffer

1. In a terminal, run `nvim`. If the explorer opens, press `Space e` to hide it. Type `:enew` and press `Enter`. You have an empty **buffer**, Neovim's in-memory copy of some text.
2. Press `i` to enter Insert mode. Type the following three lines, pressing `Enter` between them.

   ```text
   read the change
   follow the function
   check the result
   ```

3. Press `Esc`. You're in Normal mode, where letters are commands. Press `gg` to go to the top. Use `j` and `k` to move down and up, `h` and `l` to move left and right.
4. Type `/function` and press `Enter`. The cursor lands on the word in line two. In a longer file, `n` repeats the search and `N` goes the other way. Use `:nohlsearch` to clear highlighting.
5. Press `A` to append at the end of the line, type ` twice`, then press `Esc`. Press `u` to undo that edit and `Ctrl-r` to redo it.
6. Press `V` to select the whole line. Press `j` to extend the selection by one line. Press `Esc` to cancel. This is the same selection you'll use to comment on code.
7. In this disposable buffer only, use `:q!` to discard the practice text and close the window.

## When working on real files

Use `:w` to save, `:q` to close the current window, and `:qa` to quit all windows. If Neovim warns about unsaved changes, stop and inspect them. The `!` in `:q!` permits discarding work.

The current line shows its file line number. Other numbers show the distance from the cursor. Try `3j` to move down three lines or `42G` to visit line 42 in a longer file.

**Where it comes from** — All the editing and movement commands here are native. This config sets relative numbers and maps `Space e` to the Snacks explorer. For more native practice, run `:Tutor`.

**Repeat** — In a fresh empty buffer, type two lines, leave Insert mode, find a word, append text, undo it, and quit.

[All lessons](README.md) · [Next — Find files](02-find-files.md)
