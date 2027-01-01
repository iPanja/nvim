# Neovim practice guide

Keep this page open beside your terminal. Pick one task, follow the steps once, then try the **Repeat** line from memory. You can start with any lesson.

| I want to… | Start here | Keys to remember |
| --- | --- | --- |
| Get comfortable moving around and editing | [First five minutes](01-basics.md) | `Esc`, `i`, `u`, `:q` |
| Find a file and keep two places open | [Find and compare files](02-find-files.md) | `Space ff`, `Space wv`, `Space wp` |
| Trace a function through a project | [Follow code and get back](03-follow-code.md) | `gd`, `Space cr`, `Ctrl-o` |
| Review a PR, a commit, or unfinished work | [Read a Git review](04-review.md) | `Space gb` or `Space gl`, `Space gj`, `Space gs` |
| Give T3 Code precise feedback and check the fix | [Hand off review notes](05-handoff.md) | `Space aa`, `Space ay`, `Ctrl-l` |
| Understand an error or warning | [Read diagnostics](06-diagnostics.md) | `Space cj`, `Space ck`, `Space cl`, `Space ct`, `Space cd` |
| Ask about code or an error | [Ask a mentor](07-mentor.md) | `Space aq`, `Space ae`, `Space at` |
| Inspect staging or find a GitHub review | [Git and PR practice](08-git.md) | `Space gt`, `Space gd`, `Space gr` |
| Separate concurrent assignments | [Worktrees and layouts](09-worktrees.md) | `Space gw`, `Space ss`, `Space sr` |
| Trace a failure and review a fix | [Investigate a failure](10-verification.md) | `Space qp`, `Space ft`, `Space ar`, `Space gv` |

**First real review?** Go straight to [the practice review](04-review.md#practice-on-one-commit). Then try [adding a comment](05-handoff.md#collect-two-comments) without sending it.

## How to read the keys

- Start in Normal mode. Press `Esc` to leave typing or selection mode. Capital letters matter.
- `Space gs` means tap and release Space, then press g, then s. On the Iris CE, holding Space switches layers. Pause after `Space g` to see the menu. If it disappears, press `Esc` and start again.
- `Ctrl-o` means hold Control and tap the letter o. `]c` means tap the closing bracket, then lowercase c.
- For commands starting with `:` or searches starting with `/`, type the text and press `Enter`.
- A **picker** is a searchable list with a preview. Type part of a name, move with `Ctrl-j` and `Ctrl-k` or the arrow keys, and press `Enter` to choose. Press `Esc` to cancel.

## Where the keys come from

**Native** means Neovim provides the command. **Plugin** means an installed extension provides the behavior, sometimes only in its own window. **Config** means this setup chose the shortcut or added the action. For example, `Space gf` is a custom shortcut that opens a Snacks picker over Neovim's quickfix list, filled by the review plugin.

To investigate a key, run `:verbose nmap gd` in the file where you use it. For a Visual mapping, try `:verbose xmap <Space>ca`. “No mapping found” can mean the native key still works. Try `:help gd` and close help with `:q`.

## Keeping the guides useful

When a shortcut or workflow changes, update the matching lesson and its Repeat line alongside the [shortcut guide](../README.md#shortcut-guide). For a new lesson, start with a real task, state what must be open, walk through one example, explain how to get back, and add it to the table. Keep the quick reference short.
