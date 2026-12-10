# Claude Desktop Builder's Guide (Start Here)

Most people using this repository are **office builders** — operations leads, founders, analysts, and small-team power users who build their skills, plugins, and automations inside **Claude Desktop** (switching between the **Cowork** tab and the **Code** tab), not terminal-first software engineers.

You do **not** need a terminal fleet, Linux servers, or complex orchestration to get 80% of the value. Start in Claude Desktop, and only step up to CLI tools or a multi-session fleet if and when you outgrow it.

## 1. Your daily layout in Claude Desktop

| Desktop tab | What you do there | What lives there |
|---|---|---|
| **Cowork** | Daily business operations (orders, mail triage, reconciliations, reports) | Your active Team/account plugins, connectors (Drive, Gmail, MCPs) |
| **Code** | Building and maintaining your skills, plugins, docs, scripts, and specs | Your local project folder (a git repo synced to GitHub), OpenSpec docs, `external/` reference corpora |

**Rule of thumb:** build and test changes in **Code**, then publish them so you and your colleagues use them cleanly in **Cowork**.

## 2. Six habits that make Claude Desktop smooth

1. **Keep the project folder outside Google Drive / OneDrive.** Put it under `Documents\Claude_projects\<project-name>` (no spaces or accented characters). GitHub is your backup and team sync; cloud-sync folders corrupt `.git`.
2. **Use the `+` button on your project for fresh sessions.** Watch the token/context indicator. Around 350–400k tokens (or after finishing one topic), ask Claude to save the current state and decisions to a Markdown note, then click `+` to start a clean session and point it at that note.
3. **Install a lightweight file viewer (like Zed).** You don't need to learn a developer IDE — Zed is simply a clean, fast folder and Markdown viewer so you can read the specs, inventories, and skills Claude writes.
4. **Match browser profiles to Claude accounts.** If you use the `Claude in Chrome` extension, Chrome must be signed into the **same** Claude account as Claude Desktop. Use a separate Chrome profile if you have both a personal and a company account.
5. **Drop reference material into `external/`.** Paste existing docs, system maps, exports, or this repository (`external/aiplus-harness/`) into `external/` and tell Claude to treat it as read-only reference material so it checks facts instead of guessing.
6. **Check permissions on Windows.** Native Windows has no OS sandbox for Claude Code. Avoid leaving `bypass permissions` turned on permanently, and never store passwords or API keys in project files or task sheets.

## 3. The growth ladder (only climb when you need it)

```
Level 1 — Claude Desktop (Cowork + Code)           ← Recommended starting point for most office builders
  • One repo on GitHub, role-based plugins, OpenSpec specs, basic secret checks, manual handoff + fresh chats

Level 2 — Structured Team Builder (Desktop + light CLI tools)
  • Local Markdown KB search (`@blackbelt-technology/pi-dashboard-kb` or `AI+ Kereső`)
  • Git hooks & CI gates (`templates/scripts/gate.sh`), reverse-spec of legacy workflows, starter skills

Level 3 — Power User / Multi-Session Fleet (optional)
  • Terminal Claude Code + `set-core` fleet dashboard (many parallel repos, phone question relay, `set-leakscan`)
  • `set-claude-handoff` auto-clear, `set-copilot` dictation & live meeting copilot, `set-agent-comm` agent bus
  • `aiplus-desktape` (zero-token desktop UI replay) or `pi-agent-dashboard`
```

You never have to reach Level 3 to succeed — Level 1 and Level 2 already give a small company a disciplined, versioned, team-ready AI workflow.
