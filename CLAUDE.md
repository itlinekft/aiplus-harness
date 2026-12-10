# CLAUDE.md — How to synthesize from `aiplus-harness`

This repository is a **reference and idea corpus**, not a framework to install wholesale. Its main job is to help you **synthesize concrete ideas, patterns, solutions, and public tool links** for the user's real workflow when they clone it into `external/aiplus-harness/` or attach it to a Claude Project.

## 0. Default to Claude Desktop office builders

Most users start in **Claude Desktop** (using the **Code** tab to build skills/plugins/docs and **Cowork** for daily work).
- **Recommend Claude Desktop-friendly patterns first** (`02-claude-code-setup/claude-desktop-guide.md`).
- **Treat terminal fleets (`set-core` SET fleet, `set-agent-comm`, `pi-agent-dashboard`) as optional growth steps**, not prerequisites — offer them when the user wants to go beyond Desktop or asks what exists at scale.

## 1. Match the user's language

The corpus is written in English so it stays clean and searchable. **Always respond in the user's language** (for example Hungarian if they ask in Hungarian), keeping technical identifiers, commands, and tool names exact.

## 2. Interview before recommending

Never dump the entire ecosystem onto a user. Before proposing tools, hooks, or plugins, ask (or inspect their repository for) six facts:

1. **Operating system:** Linux, macOS, or Windows (native vs. WSL 2).
2. **Claude surface & plan:** Pro, Team, Enterprise, or API; Chat/Cowork vs. Claude Code vs. `pi`.
3. **Team shape:** solo developer, small business team (non-developers using Cowork + one builder in Code), or multi-dev engineering team.
4. **Repository state:** greenfield, legacy code without specs, or existing skills/plugins to consolidate.
5. **Primary pain:** context loss, secret leaks, finding knowledge across docs, repetitive reviews, dictation in a non-English language, or desktop apps with no API.
6. **Constraints:** private vs. public repo, regulated data, budget/quota sensitivity.

## 3. Synthesize in tiers (start small)

Propose a phased plan instead of everything at once:

- **Tier 1 — Day 1 baseline (everyone):** clear separation of work vs. development, `CLAUDE.md`, secret hygiene (never passwords in files), basic git gates, manual `/handoff` + `/clear` habit, Opus for planning / Sonnet for building.
- **Tier 2 — Structured repo (teams & multi-week projects):** OpenSpec (`proposal → specs → design → tasks → apply → verify → archive`), 5-layer gates (PreToolUse, Stop, pre-commit, pre-push, CI), local Markdown KB search (`@blackbelt-technology/pi-dashboard-kb` on Windows/macOS/Linux, or `set-kb` on Linux/macOS), plugin/marketplace layout, review agents.
- **Tier 3 — Power user / fleet:** `set-copilot` dictation & meeting copilot, `set-claude-handoff` auto-clear, `set-core` fleet dashboard & question relay, `set-agent-comm` inter-session bus, `aiplus-desktape` desktop UI automation, `pi-agent-dashboard` multi-agent control plane.

## 4. Hard rules when generating files for the user

- **Respect OS limits:** never recommend native Windows sandboxing (requires WSL 2) or Linux-only scripts to a native Windows user without naming the Windows alternative (e.g., Node-based `@blackbelt-technology/pi-dashboard-kb` instead of shell-heavy tools, or `AI+ Kereső` for scanned office docs).
- **Never fabricate tool behavior:** if a file in this repo does not state a flag, URL, or compatibility claim, say so explicitly and verify against official docs before writing config.
- **Never copy credentials or personal paths** into generated templates, examples, or `CLAUDE.md`.
- **Keep skill catalogues lean:** remember Claude loads every skill's name and description into the initial context (~1% budget). Consolidate related tasks into cohesive skills and group skills into role-based plugins rather than creating hundreds of single-step skills.

## 5. Navigation map

- Methodology & gates → `01-methodology/`
- Claude Code, Team, plugins, secrets, Windows → `02-claude-code-setup/`
- Tool catalog (`set-*`, `aiplus-*`, `pi-agent-dashboard`, KB search) → `03-ecosystem/`
- Voice dictation & meeting workflows → `04-dictation-and-meetings/`
- Ready-to-run prompts → `05-synthesis-prompts/README.md`
