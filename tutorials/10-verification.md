# Investigate a failure

## From terminal output to code

1. In this configuration checkout, copy the two lines below to the system clipboard. These are sample locations.

   ```text
   init.lua:1:1: Inspect startup
   lua/fletcher/plugins/git.lua:1: Inspect Git shortcuts
   ```

2. Press `Space qp`. The custom importer reads plain locations relative to the worktree root or as absolute paths. It skips unmatched lines. Ask an agent for one plain `path:line:column: message` per finding.
3. Press Enter on the first entry in Neovim’s quickfix window. Use `Space qj` and `Space qk` to move between entries. Preview with `Space qf`, close the list with `Space qc`, and reopen with `Space qo`. Native `:colder` returns to an earlier list.
4. In a project with tests, press `Space ft` on a source file. The picker matches names such as `cart_test.go`, `test_cart.py`, `cart.spec.ts`, `cart.test.tsx` and `cart_spec.lua`. Try it again from a test. Rust also includes same-named files in other directories. For inline Rust tests, search for `#[test]` in the buffer.

## Review the fix

1. Select a small change with `V` and motion keys. Press `Space ar` and inspect the mentor draft. Include the failure and expected behavior before sending. Only share authorized code. Normal mode includes the current line. See [Ask a mentor](07-mentor.md) for setup.
2. In a modified source file, use `Space gj` or `Space gk` and preview the hunk with `Space gv`. Run your verification command in the terminal.
3. When ready, `Space ga` stages the current hunk or unstages an already staged hunk. Check `Space gt` before committing. Skip staging during practice.
4. On a clean tracked file, select lines and press `Space gy` to copy a permalink. Check that the remote contains the linked commit before sharing. For local edits, copy a relative reference with `Space al`.

**Repeat** Import the sample, jump to the second location and prepare a review draft without sending it.
