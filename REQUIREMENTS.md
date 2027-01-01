# Neovim requirements

Build toward the [goals](README.md) one stage at a time. These are targets, not a list of installed features. Use Neovim or plugin defaults unless a goal calls for a change. Keep essential shortcuts few and discoverable.

## 1. Foundation

- Support Neovim 0.12+ on Linux, macOS, and Windows. Prefer built-ins available in 0.12.
- Enable `vim.loader` in `init.lua`. Under the Neovim config root, use `lua/fletcher/config` for settings, `utils` for shared helpers, and `plugins` grouped by purpose.
- Use Space for both leaders, `unnamedplus` for the system clipboard, and hard tabs four columns wide.
- Show absolute numbers on the current line and relative numbers elsewhere. Highlight the cursor line, disable wrapping, and keep the sign column visible.
- Use native splits and jump history. Group window, buffer, and tab navigation under Space in WhichKey. Prefer a tap of Space followed by lowercase letters for frequent actions on both a standard laptop and the main layer of the Iris CE. Provide `Space we` alongside `Space w=` for equalizing panes. Document custom mappings and keep buffer closing independent of the split layout.
- Maintain short, task-based [tutorials](tutorials/README.md) for beginners. Distinguish native commands, plugin behavior, and custom shortcuts. Include a repeatable exercise and keep examples in sync with workflow changes.

## 2. Workspace and navigation

- Use one instance per project or worktree. Open a toggleable explorer at the launch directory unless a file or directory was specified explicitly.
- Scope project actions to the enclosing Git worktree, falling back to the starting directory. Show hidden files, respect ignore rules with an override, and exclude `.git`.
- Use adaptive picker previews for files, text, buffers, recent files, and symbols. Support searching the current buffer or word and resuming a search.
- Quietly refresh visible clean files while reading, even without focus or buffer changes. Also check on return and allow manual refresh. Preserve unsaved work on changes, moves, or deletion. For conflicts, offer the disk version, comparison, or keeping edits. Warn before overwriting or recreating files.

- Copy worktree paths without switching the running instance. Save and confirm restoration of a manual file layout per root outside the checkout. Preserve normal startup and block restores with modified buffers.
- Find existing source and test counterparts by filename using the worktree picker.

## 3. Appearance and code structure

- Start with a readable theme and clear file, branch, and worktree context. Use Nerd Font icons in the tabline, statusline, completion menu, and explorer.
- Keep explorer filenames high contrast across themes, including hidden and Git-modified files. Preserve colored icons and Git status indicators.
- Use Tree-sitter where supported. Open source files expanded and keep manual fold controls available. Disable folding in picker previews so the selected line stays visible. Keep review diffs readable.

## 4. Language support

- Support Lua, Go, Rust, TypeScript/JavaScript (including TSX and JSX), and Python with navigation, diagnostics, and completion. Add formatting, pairing, and server overrides as needed.
- Map definition, declaration, and type definition to plain keys. Group references, callers, callees, LSP buffer and workspace symbols, diagnostics, code actions, rename, and manual formatting under `Space c` (Code). Show the group in Normal and Visual modes for available actions.
- Keep diagnostic signs and underlines. Add `Space cj` and `Space ck` for next and previous diagnostics while preserving native `]d` and `[d`. Show full messages and sources on demand for the current line (`Space cl`). Use `Space ct` to toggle native virtual lines for the current line across the session, off at startup. Keep the popup available in either state. Preview reported diagnostics in the current buffer (`Space cd`) or project (`Space cD`) without starting a scan.
- Keep mappings buffer-local while a supporting server is attached. Check buffer and selection formatting separately. Never format the whole buffer from a selection. Preserve built-in jumps and Tree-sitter symbols without a server.
- For definition, declaration, type definition, reference, and call navigation, jump directly to one result and preview multiple results in the picker.

## 5. Git and local review

- Use Commentary for line, motion and selection comments without changing the review base shortcut.
- Keep Fugitive status, index comparison and blame under `Space g`. Offer Octo repository PRs and requested reviews through Snacks when GitHub CLI is installed. Keep local review independent of GitHub authentication and avoid automatic branch changes.
- Review from a fresh Neovim session in the existing checkout without needing a PR or running agent. Show the scope. Prefer the combined change from the chosen merge base through the working tree, including untracked files. Allow local-only or committed-only review. If the base is unknown, show local changes and offer base selection.
- Prefer a scrollable patch, a toggleable file list, collapsible bulky changes, and jumps to source and back. In unified reviews, map `Space gj` and `Space gk` to the plugin’s next and previous hunk jumps (`]c` and `[c`). Side-by-side comparison is optional.
- Find changed files or search only added and removed lines. Keep deleted matches accessible in the diff. Start with existing Git tools for repository operations.

- Use buffer-local Gitsigns navigation, preview and staging in source files. Keep unified review navigation intact. Copy remote commit links for clean tracked lines or selections.

## 6. Agent handoff and verification

- Copy repository-relative paths with optional line ranges. Collect optional line comments as editable Markdown for the clipboard, identifying old lines when needed. Avoid persistent review tracking.
- Import clipboard locations with optional columns relative to the worktree into quickfix. Support preview, list controls and next/previous jumps without running clipboard text.
- Draft a second review from the current line or selection using the mentor provider. Ask for concrete failure cases and verification steps. Leave the draft unsent.
- Keep orchestration and test runs external. Make it easy to jump to a reported file and line.
- Open CodeCompanion’s inline prompt with `Space ai` for the buffer in Normal mode or selected whole lines in Visual mode. Default to OpenCode Build independently of mentor settings. Review changes with the plugin’s `ga` and `gr` for one hunk or `g2` and `g3` for all remaining hunks.
- Offer on-demand CodeCompanion mentor chats rooted in the worktree. Default to OpenCode and let `Space am` choose Codex or Claude Code for new chats. Use `Space at` to toggle the last conversation and `Space ao` in chat for provider mode and model options.
- Always start a fresh mentor session with `Space ac` in Normal mode. Use the selected provider and teaching prompt, omit the snippet and leave the question unsent. Keep CodeCompanion’s `gx` for clearing messages in the current chat.
- Render Markdown live in CodeCompanion chats in Normal mode and show raw Markdown in Insert mode. Leave ordinary Markdown files unchanged.
- Draft questions (`Space aq`), explanations (`Space ax`) and project practice comparisons (`Space ab`) from the current line or selection. Include live text and line diagnostics for `Space ae`. Show the draft before sending. Read the editable [teaching prompt](prompts/mentor.md) for each new chat and support quick and deep answers.
- Request discussion-oriented agent modes by default, show agent approval requests, and allow switching to edits on explicit request. Keep credentials outside the repo.

## Environment

- Available tools include Git, tree-sitter, curl, tar, Rust, Go, Node.js with npm or pnpm, ripgrep, fd, Lazygit, and delta. Account for npm when using Mason to install language servers.

## Implementation checks

This config is a Git repository. Keep checks light. Run `nvim --headless +qa` and inspect changed mappings with `:verbose map <key>` in the relevant mode. Leave behavior checks to the user. Do not create test projects or drive the UI.
