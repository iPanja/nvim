# Find and compare files

**Goal** — Keep one file visible while you investigate a second one. Start Neovim in this configuration's Git checkout for the examples, or substitute two files from your project.

## Find a file by name

1. Press `Space ff`. Type `navigation.lua` and press `Enter` on the match. In this config, project searches cover the enclosing Git worktree even if you started in a subdirectory.
2. Press `Space e` to toggle the explorer. When focused there, use `j` and `k` to move, `l` to open an item, and `h` to collapse a directory. Use `Space e` to hide the explorer and return to the file.
3. Source files open expanded. Try `za` on a function to toggle its fold, `zM` for a folded overview, and `zR` to expand everything again.

## Find a file by its contents

1. Press `Space wv`. You should see two **windows** showing the same buffer. A window is a pane. Splitting doesn't duplicate the file on disk.
2. Press `Space fg` and type `FletcherRefresh`. Choose the result in `workspace.lua`. Now you can compare the search settings in one pane with the workspace setup in the other.
3. Press `Space wp` twice to switch back and forth. Use `Space wh` or `Space wl` to choose the pane on the left or right. Use `Space we` to make the panes equally wide.
4. Focus the pane showing `workspace.lua` and press `Space wc` to close that pane. Press `Space fb` to find the buffer again. Closing a window usually leaves its file available.

## Choose the smallest search

| What you know | Use |
| --- | --- |
| Some of the filename | `Space ff` |
| A phrase anywhere in the project | `Space fg` |
| A word already under the cursor | `Space fw` |
| Text in this file only | `/` followed by text and `Enter`, or `Space fl` for a picker |
| You just closed the picker | `Space fp` to resume |

**Where it comes from** — Search with `/`, folds, buffers, and windows are native. The [navigation config](../lua/fletcher/plugins/navigation.lua) uses Snacks for the explorer and pickers. The [window shortcuts](../lua/fletcher/config/keymaps.lua) wrap native commands.

**Repeat** — Find a file, split, search for text in a second file, switch panes, and close only the extra pane.

[All lessons](README.md) · [Next — Follow code](03-follow-code.md)
