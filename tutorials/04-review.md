# Read a Git review

**Goal** — Choose the right changes, skim the files, investigate one line, and return to the patch. Start in the checkout where the work happened. A T3 Code task may have its own worktree, a separate directory for the same repository.

## Practice on one commit

Use a repo with at least two commits. You can do this in the Neovim config checkout, even with a clean working tree.

1. Run `git log -2 --oneline` in the terminal. The first entry is the commit you'll inspect. Start `nvim` there and open a source file with `Space ff`.
2. Press `Space gb`. At **Review base**, clear any prefilled text with `Ctrl-u`, type `HEAD~1`, and press `Enter`. Git calls the current commit `HEAD`. Here you're comparing it with its first parent.
3. Press `gg` **without Space** to go to the top of the patch, then `Space gj` to reach the first hunk. A **hunk** is a group of nearby changes in a file. Look for `@@` marking the hunk, `+` for added lines, and `-` for removed lines. Unchanged lines around them give context.
4. Press `Space gj` again, then `Space gk` to go back. With only one hunk you may wrap around to it. The plugin also accepts `]c` and `[c` for these jumps. Try `]C` with uppercase C to move by smaller blocks of changed lines.
5. Pick a distinctive word on a changed line. Press `Space gs`, type the word, and press `Enter`. You should land **in the patch**, even if the word was deleted. Press `q` in the review to close it when you're done.

These steps only inspect changes. Avoid `dp` and `do` in a review while practicing. The plugin uses them to stage and unstage changes.

## Choose the right review

Run `git status --short --branch` in the terminal first. Check the branch and whether any files are still uncommitted.

| What happened? | Open | What you see |
| --- | --- | --- |
| The agent left changes on disk | `Space gl` | Local changes since `HEAD`, including staged, unstaged, and untracked text files |
| The agent committed a branch or opened a PR | `Space gb` | Committed changes since the common ancestor with the base you enter |
| Some work is committed and some is still local | `Space gg` | Branch and local changes in separate sections, using the default remote base when known |
| The automatic base is missing or wrong | `Space gc` | Branch and local changes with a base you supply |

**Staged** means selected for the next commit. **Unstaged** means edits to tracked files that haven't been staged. **Untracked** means Git hasn't added the file yet. A file may appear in several sections. Read them in order to see whether later edits change an earlier decision. Unsaved editor text isn't on disk yet.

## Review a pull request locally

1. Check the PR's **head** (the proposed branch and latest commit) and **base** (the branch it would merge into). Open the checkout for the head branch. If you need a separate checkout, use your usual Git tools first.
2. In that directory, check `git status --short --branch` and `git log -1 --oneline`. Confirm the commit matches the PR. If your base is on `origin`, run `git fetch origin` to refresh remote references. Fetching doesn't switch branches or update the checked-out files.
3. Start Neovim, open a file, and press `Space gb`. For a PR targeting `main` on `origin`, enter `origin/main`. For a PR targeting `develop`, enter `origin/develop`. The base is the destination branch. Entering the PR branch itself can produce an empty review.
4. Press `Space gf` to scan the changed files. Start with a test or entry point. Select it with `Enter`, then use `Space gj` and `Space gk` to read nearby changes. Use `za` to collapse a bulky file and `zR` to expand all files.
5. Search a changed function name with `Space gs`. Compare the implementation with its tests. Use [review notes](05-handoff.md) for questions. Post comments or approve the PR in your hosting app separately.

For a file list that stays open, run `:copen`. This opens Neovim's **quickfix** window. Pick a file with `Enter` to jump to it in the patch. Use `:cnext` and `:cprev` to move between files, then `:cclose` to hide the list.

## Inspect source without losing the patch

1. Put the cursor on an added line in the patch. Press `Space wv` to show the same review in two panes.
2. Press `Enter` on the line in one pane. The plugin opens the working file or focuses it if already visible. **The source is today's file on disk.** Local edits may have moved the code since the commit. For a deleted file, stay in the patch.
3. In source, try `gd` on a call and `Ctrl-o` to return. Then use `Space wp` to switch back to the review. If you opened an extra source pane, close just that pane with `Space wc` while focused there.
4. If you opened source without splitting and the review disappeared, reopen the same scope and use `Space gf` to find the file again.

## When the review looks wrong

- **Empty local review?** Check `git log -1 --oneline`. The agent may have committed everything. Try `Space gb`.
- **Missing branch changes?** Without a known remote default, `Space gg` falls back to local changes. Use `Space gc` with a known base.
- **No `Space gs` or `Space gf`?** Focus the unified patch. These mappings only exist there.
- **Agent just changed files?** Press `Ctrl-l` (lowercase L) in the patch to refresh. Use `Space r` in source to check loaded files on disk.

**Where it comes from** — The [review config](../lua/fletcher/plugins/review.lua) defines the `Space g` shortcuts. The diffs-collection plugin generates the patch and handles hunk jumps, refresh, and opening source. Quickfix, split windows, and fold commands are native. See `:help diffs-collection` for the plugin guide.

**Repeat** — Choose a scope, find a file, jump forward and back with `Space gj` and `Space gk`, search changed lines, split, inspect source, and return to the same patch.

[All lessons](README.md) · [Next — Hand off feedback](05-handoff.md)
