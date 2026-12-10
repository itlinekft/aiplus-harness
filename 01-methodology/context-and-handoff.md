# Context Hygiene, Session Handoff, and Cost Control

## Why `/handoff` + `/clear` beats auto-compact

In a real production measurement from [`set-claude-handoff`](https://github.com/tatargabor/set-claude-handoff): over two working days, **62 forced compacts** occurred and **69% of the token budget** went into re-reading accumulated context instead of doing new work.

Compaction is lossy in the wrong way: it summarizes prose smoothly while quietly dropping which parallel thread is still open, which numbers were measured vs. guessed, and which decisions only a human can make.

## Practical thresholds

- **Watch the status line** (show context tokens, session ID, folder, git branch).
- **Treat ~350–400k tokens as the soft ceiling** (even on a 1M window). Above that, start planning a clean reset rather than pushing through.
- **Avoid resuming stale long chats after idle gaps.** Resuming a huge context after prompt cache expiry re-pays the full input cost; a fresh session with a handoff sheet starts at a few thousand tokens.
- **Model routing:**
  - Use **Opus** (or top reasoning tier) for architecture, discovery, and hard debugging.
  - Use **Sonnet** for routine implementation, skill authoring, and documentation edits — faster and far lighter on 5-hour / weekly quotas.

## The `/handoff` pattern

Before clearing, write a concise, ID-tagged Markdown sheet (gitignored under `.set/handoff/<MMDD>-<4hex>--<slug>.md`):

1. **All open threads** (not just the last task — list every parallel item so nothing is dropped).
2. **Measured state only** — git SHA, test counts, file paths from actual commands (unmeasured = `not measured`).
3. **Human decisions separated from agent work** — mark anything requiring owner approval explicitly so the next session stops there instead of guessing.
4. **Exact next step** — the first file to read and command to run.

Then run `/clear` (or open a new session) and load only that handoff file.

For automation (watchers, presence check so `/clear` never fires mid-sentence, warm-idle rotation before Anthropic's ~54 min idle compaction, and drift-guarded auto-continue), install [`set-claude-handoff`](https://github.com/tatargabor/set-claude-handoff).

## Measuring what actually eats your context

If a project feels expensive even on fresh sessions, audit the real wire payload:
- Check `MEMORY.md` size: Claude Code injects only the **first 200 lines or 25 KB** of `MEMORY.md` silently truncating the rest. Keep `MEMORY.md` as a 1-line-per-topic index.
- Check skill count & description length: every installed skill's `name` + `description` loads at startup (~1% context budget).
- Check MCP server tool counts: disabling unused MCP servers often frees 10–30k tokens per turn.
- On `pi`, [`context-budget`](https://github.com/BlackBeltTechnology/pi-agent-dashboard/tree/main/packages/context-budget) attributes exact bytes/tokens per turn to system prompt blocks, skills, and tool schemas.
