# Follow code and get back

**Goal** — Answer “What does this function do, and who else uses it?” Start in a source file with a [language server](../README.md#language-tools) running. A language server understands names and types across files. Neovim communicates with it through the Language Server Protocol (LSP).

## Follow one call

1. Find a call such as `saveOrder(order)` in your project. Put the cursor on the function name, away from the parentheses. If you're reading a review, [open the source first](04-review.md#inspect-source-without-losing-the-patch).
2. Press `K` for hover information. If a floating window appears, press `q` when focused inside it or move the cursor in the source to dismiss it. Return to the name.
3. Press `gd`. With one definition you go straight there, even across files. With several, preview the choices and press `Enter`. Use `zv` to reveal the cursor line if it's folded.
4. Read the function. Find another call in its body and press `gd` again. Now press `Ctrl-o` once per jump to retrace the path. Press `Ctrl-i` to go forward again. Jump history belongs to the current window.

**Try it in this checkout.** Open `lua/fletcher/plugins/review.lua`, press `zR`, then search for `/local parsed = hunks()`. Put the cursor on `hunks` and press `gd`. You should land on the local function that reads the review's parsed changes. Press `Ctrl-o` to return. Then try a call imported from another file in your own project.

## Find the impact of a change

On the function name, press `Space cr` for references. Preview a use and open it with `Enter`. Return with `Ctrl-o`. To keep the definition visible, choose a result with `Ctrl-v` instead and use `Space wp` to switch panes.

Pause after `Space c` to see what the current server offers.

| Question | Keys |
| --- | --- |
| Which functions call this one? | `Space ci` for incoming calls |
| What does this function call? | `Space co` for outgoing calls |
| Where is this value's type defined? | `gy` |
| What's defined in this file? | `Space cs` for LSP symbols or `Space fs` for Tree-sitter |
| I know a symbol's name but not its file | `Space cS` with uppercase S |

## If the jump fails

Wait for the server to start, then check `:checkhealth vim.lsp`. Without server support, native `gd` searches for a local declaration and may stay in this file. Try `Space fw` for a text search across the checkout. It can also find comments and unrelated names.

**Where it comes from** — Jump history, `zv`, and LSP hover are native. The [language config](../lua/fletcher/plugins/languages.lua) maps supported jumps and searches to Snacks pickers. Some servers omit call hierarchy even when definitions work.

**Repeat** — Follow a definition, find a different use, and retrace both jumps in the same pane.

[All lessons](README.md) · [Next — Review a change](04-review.md)
