# Git and PR practice

1. Open a tracked source file in a quiet checkout. Use Commentary’s `gcc` twice to toggle a line comment and restore the line. Try the same with native `Vj` to select two lines and `gc` to toggle them. Reselect with `gv` before the second toggle.
2. Press the custom `Space gt` shortcut for Fugitive status. On a changed file, use `=` to inspect the patch. The Fugitive key `-` stages or unstages changes, so skip it during practice. Press `q` to close status.
3. In a GitHub project, press `Space gr` for review requests or `Space gp` for repository PRs. Select a PR with Enter. Read the description without writing the buffer. Octo can send edits to GitHub on `:w`.
4. When ready to create a pending GitHub review, use `:Octo review start`. Use `:Octo review resume` for an existing one. Inspect your comments before `:Octo review submit`. For a private draft, use [local handoff notes](05-handoff.md) in a local review instead.

**Repeat** Find a changed file in status, inspect its patch, then find a review request without switching branches.
