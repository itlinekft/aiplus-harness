---
name: synthesize-harness
description: Use when setting up Claude Code, OpenSpec, gates, or a plugin workflow in a new or existing repository, or when the user asks how to organize their AI development harness.
---

# Synthesize Harness

Build a phased, OS-aware AI coding harness tailored to the current repository instead of dumping generic boilerplate.

## Procedure

1. **Inspect the repository first** (read `README.md`, `CLAUDE.md`, `package.json` / `pyproject.toml`, `.claude/`, `openspec/`, `.github/workflows/` if present).
2. **Interview for missing context** (ask only what inspection did not prove):
   - Operating system (Linux, macOS, native Windows vs. WSL 2).
   - Claude surface & plan (Pro, Team, Enterprise, API; Cowork/Chat vs. Code).
   - Team shape (solo dev, mixed business + builder team, multi-dev engineering team).
   - Primary pain point (context loss, secret leaks, doc search, legacy code without specs, repetitive reviews, non-English dictation).
3. **Propose a 3-tier plan** in the user's own language:
   - **Tier 1 (Day 1):** `CLAUDE.md`, secret hygiene, manual handoff + `/clear` habit, Opus-for-plan / Sonnet-for-build.
   - **Tier 2 (Structured repo):** OpenSpec, single `scripts/gate.sh` enforced across Claude hooks + git hooks + CI, local Markdown KB search, role-based plugins.
   - **Tier 3 (Scale):** multi-session dashboard, inter-agent bus, dictation/meeting copilot, zero-token desktop replay.
4. **Stop for approval** before creating or modifying repository files.

## Hard rules

- Never recommend native Windows sandboxing (requires WSL 2) or Linux-only scripts to a native Windows user without naming the cross-platform alternative.
- Never place credentials or personal machine paths in any generated template.
- Keep skill descriptions short and cohesive; consolidate recurring processes instead of creating hundreds of micro-skills.
