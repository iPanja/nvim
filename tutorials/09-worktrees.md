# Worktrees and layouts

A Git worktree gives a branch its own files and index. Keep one Neovim instance per checkout so your agent can continue working elsewhere.

1. From the repository root, run Fugitive’s `:Git worktree list`. To create a separate checkout when needed, use `:Git worktree add -b review-task ../review-task HEAD` with an unused branch name and directory. This starts at the current commit and leaves uncommitted edits behind.
2. Press `Space gw` and select a worktree. The shortcut copies its path. In a separate terminal, change into that directory and run `nvim`.
3. Open a file with `Space ff`, split with `Space wv` and open a second file. Close temporary panels. Press `Space ss` to overwrite this root’s saved layout.
4. Close a pane with `Space wc`. Press `Space sr` and confirm to restore the layout. Resolve unsaved edits first.

These shortcuts use native Neovim sessions under the editor’s state directory. They save file views, folds, tabs and split sizes. Save your edits separately. Chats, running jobs and review notes are outside the layout workflow. Startup still opens your explorer as usual.

**Repeat** Restore the two-file layout after restarting Neovim in the same worktree.
