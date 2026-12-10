---
name: session-handoff-starter
description: Use when context approaches 350-400k tokens, before running /clear, or when handing a multi-thread work session to a fresh Claude Code session.
---

# Session Handoff (Starter)

Write a measured, self-contained handoff sheet so a fresh session beats a forced context compaction.

## Procedure

1. **Measure state with real commands** (never guess counts, branches, or commits):
   - `git status --short`
   - `git log -n 5 --oneline`
   - Any verification command declared in `.claude/handoff.profile.md` (if present).
2. **Generate an ID** (`<MMDD>-<4 random hex>`) and write `.set/handoff/<ID>--<short-slug>.md` (ensure `.set/` is in `.gitignore`).
3. **Include four mandatory sections:**
   - **Open threads:** every parallel task from this session (not only the last one), with status (`done`, `in_progress`, `blocked`, `pending`).
   - **Measured state:** exact branch, HEAD SHA, modified files, and test/check output (or `not measured`).
   - **Human decisions needed:** separate what only a person can decide from routine work; never let the next session guess a business or outward-facing decision.
   - **Exact next step:** first file to read and first command to run.
4. **Print the handoff path and ID** so the user can run `/clear` and instruct the fresh session: `Read <path> and continue from the next step.`
