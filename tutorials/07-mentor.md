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

## Ask about unfamiliar code

Select a function with `V` and `j`, then press `Space ax` for an explanation or `Space ab` to compare it with nearby code. For your own question, use `Space aq`, then `G` and `A` to finish the question. These shortcuts start fresh drafts. In Normal mode they include the current line and its location. Select a larger region to share more unsaved code.

Edit [mentor.md](../prompts/mentor.md) to change the teaching style for future chats. You can also edit the instructions directly in one draft.

## Move from discussion to editing

Ask for a proposal first. To apply it, use `Space ao` to choose an edit-capable mode offered by the agent, then ask for the specific change. Permissions vary by agent. When offered, `gv` previews the diff, `g2` accepts once and `g3` rejects. Review the result with `Space gl` in the source window and run checks in your terminal.

**Where it comes from** — The [mentor config](../lua/fletcher/plugins/mentor.lua) builds drafts and adds the Space shortcuts. CodeCompanion manages the chat. The selected agent provides models, tools and permissions.

**Repeat** — Select a few lines, ask for a quick explanation, then request a deeper example in the same chat and return to the source.

[All lessons](README.md) · [Back to diagnostics](06-diagnostics.md)
