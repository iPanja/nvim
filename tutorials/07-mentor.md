# Ask a mentor

**Goal** — Understand a real diagnostic and ask a follow-up from the editor. Start with a [configured agent](../README.md#mentor-setup) and a project you can share.

## Explain an error

1. Open a source file and press `Space cj` to reach a diagnostic. If you need an example, follow the [temporary Lua error exercise](06-diagnostics.md#try-a-temporary-lua-error) through step 2.
2. OpenCode is the default. To choose Codex or Claude Code, use `Space am` first. This affects new chats only.
3. Press `Space ae`. A chat opens on the right. Check the file reference, the unsaved line and the messages in the draft. The agent can read other files in the project. Remove sensitive text before sending.
4. Once connected, press `Space ao` in Normal mode to check the model and mode. The active value is marked with `*`. Look for Plan or Read-only for discussion. Press `Esc` to leave the menu.
5. Press `G` then `o` to add a line. Type “Quick, what rule did I break?” Press `Esc` then `Enter` to send. Wait for the reply.
6. In the next prompt, press `i` and type “Go deep. Show a similar example in this project and explain why it works.” Press `Esc` then `Enter`. Stay in this conversation for follow-ups.
7. Press `Space at` in Normal mode to hide the chat. If you used the temporary error, return to the source and undo it with `u`. Press `Space at` again to reopen the conversation. Use `Ctrl-c` in the chat to close it.

## Start a fresh conversation

1. Press `Space ac` in Normal mode, even if a chat is already open. Check that the new draft includes the teaching prompt without a source snippet.
2. Press `G` then `A` and type “Show me a table comparing two ways to rename a variable in Neovim.” Press `Esc` then `Enter`. Stay in Normal mode to see the table render as the reply arrives. Press `i` to see the raw Markdown and `Esc` to return.
3. In a chat you’re done with, press `gx` to clear its messages. The agent may still remember the conversation. Use `Space ac` for a fresh session or `Space at` to hide and reopen the current one.

## Ask about unfamiliar code

Select a function with `V` and `j`, then press `Space ax` for an explanation or `Space ab` to compare it with nearby code. For your own question, use `Space aq`, then `G` and `A` to finish the question. These shortcuts start fresh drafts. In Normal mode they include the current line and its location. Select a larger region to share more unsaved code.

Edit [mentor.md](../prompts/mentor.md) to change the teaching style for future chats. You can also edit the instructions directly in one draft.

## Move from discussion to editing

Ask for a proposal first. To apply it, use `Space ao` to choose an edit-capable mode offered by the agent, then ask for the specific change. Permissions vary by agent. When offered, `gv` previews the diff, `g2` accepts once and `g3` rejects. Review the result with `Space gl` in the source window and run checks in your terminal.

## Try an inline edit

1. In a Lua file you can share with OpenCode, add a temporary line containing `-- TODO: read file`. Press `Esc` then `V` to select that line.
2. Press `Space ai`. Type “Replace this comment with a local function that reads a file at the given path, closes it, and returns the contents or an error.” Press `Enter` and wait without editing the buffer.
3. Review the diff. Press `g3` to reject it and keep the comment. Repeat and try `g2` to accept. For multiple hunks, move to a hunk and press `ga` to accept it or `gr` to reject it. Use `u` after review to undo the accepted edit and remove the temporary comment before saving.

Skip `V` when you want to allow changes elsewhere in the buffer. Inline editing defaults to OpenCode Build independently of the mentor chat.

**Where it comes from** — The [mentor config](../lua/fletcher/plugins/mentor.lua) builds drafts and adds the Space shortcuts. CodeCompanion manages the chat. The selected agent provides models, tools and permissions.

**Repeat** — Select a few lines, ask for a quick explanation, then request a deeper example in the same chat and return to the source.

[All lessons](README.md) · [Back to diagnostics](06-diagnostics.md)
