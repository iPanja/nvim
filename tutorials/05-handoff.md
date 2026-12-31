# Hand off review notes

**Goal** — Send an agent one request with precise locations, then inspect the fix. Start in a [review](04-review.md) or an ordinary project file.

## Share one location

Put the cursor on a relevant line and press `Space al`. Paste into a draft in T3 Code. In a source file, expect something like `src/orders.ts:42`. Use `Space ap` if the path alone is enough.

For a range, press `V` on the first line, then `2j` to include the next two lines. Press `Space al` to copy a reference such as `src/orders.ts:42-44`. In a patch, select lines on the same side of one hunk. A reference to removed code includes `(old)`. A section label may follow it.

## Turn an explanation into a review note

If you're unsure about a change, press `Enter` on an added line in the patch to open the source. Use `Space ae` on a diagnostic or select code and press `Space aq` to [ask a mentor](07-mentor.md). Check the explanation against the code, hide the chat with `Space at`, and press `Space aa` on the relevant source line. Write the specific question or change you want the agent to address. Chat messages stay separate from your review notes.

## Collect two comments

1. In the patch, move to a changed line, away from the file or hunk header. Press `Space aa`. A notes pane opens with a Markdown bullet and a reference already filled in. You're in Insert mode.
2. Type a concrete question, for example “If the request times out after the order is saved, could a retry create a duplicate?”
3. Press `Esc`, then `q` to hide the notes. Back in the patch, find a related test or another change. Press `Space aa` again and type a second comment. Try “Add a test that retries the same order and checks that only one record exists.”
4. Press `Esc`, then `q`. Use `Space an` to reopen the notes and check both entries. To edit a line, press `A` to append, type, then press `Esc`.
5. Press `Space ay` and paste into the agent's input. Read the draft before sending. Copying notes doesn't contact the agent or publish a PR review.

A follow-up might look like this:

```markdown
Please check the retry behavior in this checkout. Explain what you found,
fix any duplicate writes, and tell me which tests you ran.

- `src/orders.ts:42-44` Could a retry after a timeout create a duplicate?
- `tests/orders.test.ts:81` Cover two requests with the same order ID.
```

**Keep the draft somewhere safe before quitting.** Notes live in memory for this Neovim instance and carry over between reviews. After confirming the paste, open the notes with `Space an`. Only in the notes pane, use `ggdG` to delete all entries when starting a new task. Deleting text can replace your clipboard.

## Check the fix

1. In the terminal, check `git status --short --branch` and the latest commit. If the agent made a new commit, review it with `Space gb` and `HEAD~1`. For uncommitted edits use `Space gl`. To refresh the same review scope, press `Ctrl-l` in the patch.
2. Press `Space gs` to find the changed behavior and its test. If you know the path and line from a test failure, use `Space ff` to find the file, then type the number followed by uppercase `G`, for example `81G`. Use `zv` to reveal a folded line.
3. Run the relevant test in your terminal. Check whether the result answers your original question.

If both you and the agent edited the same file, keep your unsaved work when prompted. Run `:DiffOrig` to compare your buffer with disk before deciding what to keep. Avoid `:edit!` unless you intend to discard your edits.

**Where it comes from** — Visual selection and line jumps are native. The [review config](../lua/fletcher/plugins/review.lua) creates the references and notes. The [workspace config](../lua/fletcher/config/workspace.lua) handles refresh and `:DiffOrig`. If pasting fails, check `:checkhealth vim.provider` for clipboard support.

**Repeat** — Add a comment, hide it, add another, reopen the notes, and paste both into one draft.

[All lessons](README.md) · [Back to review](04-review.md) · [Next — Read diagnostics](06-diagnostics.md)
