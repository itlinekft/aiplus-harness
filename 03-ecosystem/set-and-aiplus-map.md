# Ecosystem Map — Public `set-*` and `aiplus-*` Repositories

Every repository listed here is **public**. Pick only the pieces that solve an actual bottleneck in your workflow.

## 1. The `set-*` harness family (`github.com/tatargabor`)

| Repository | What it does | When to adopt it |
|---|---|---|
| [`set-core`](https://github.com/tatargabor/set-core) | Fleet dashboard (`set-web`), question/permission relay hooks, `set-project` provenance-guarded deploy, `set-kb`, `set-leakscan`, `set-doctor`, `set-watchdog`, explicit non-Anthropic providers | You run multiple Claude Code sessions across several repos on Linux/macOS and want one screen, remote replies, and leak protection |
| [`set-claude-handoff`](https://github.com/tatargabor/set-claude-handoff) | `/handoff` skill + project handoff profile + optional auto-clear watcher, warm-idle rotation, and drift-guarded auto-continue | Long sessions hit compaction and lose threads or waste budget re-reading old context |
| [`set-copilot`](https://github.com/tatargabor/set-copilot) | Voice dictation (`/ds`, `/dd`) via Soniox (60+ languages incl. Hungarian) or local Whisper, plus a live meeting copilot cross-referenced against your KB | You dictate in a language `/voice` doesn't cover, dictate longer than 2 min, or want live meeting fact-checking inside Claude Code |
| [`set-agent-comm`](https://github.com/tatargabor/set-agent-comm) | File-based inter-agent messaging bus (`sac`) with rooms, typed messages (`QUESTION`/`ANSWER`/`FACT`/`REQUEST`), registry, CLI & MCP | Multiple parallel Claude Code sessions on one machine need to coordinate without overwriting shared files |
| [`set-atlas`](https://github.com/tatargabor/set-atlas) | Generates a compact structural map of a running web app's UI (screens, menus, actions) for agents | Agents redesign or test a large UI and need an accurate surface map before touching code |
| [`set-demo`](https://github.com/tatargabor/set-demo) | Records feature demos from a live web app: one scenario YAML → MP4 + self-contained HTML page | You want repeatable product demos without manual screen recording |

## 2. The public AI+ open tools (`github.com/itlinekft`)

| Repository | What it does | When to adopt it |
|---|---|---|
| [`aiplus-plugins`](https://github.com/itlinekft/aiplus-plugins) | Public Claude plugin marketplace for ITLine AI+ modules (`aiplus` meeting assistant, free `aiplus-office`, etc.) | You want ready-made Claude Desktop/Code plugins or a clean reference for `marketplace.json` + `plugin.json` structure |
| [`aiplus-office`](https://github.com/itlinekft/aiplus-office) | Free AI+ module so Claude creates real Word, Excel, PowerPoint, and PDF files locally | Business users or agents need reliable `.docx`/`.xlsx`/`.pptx`/`.pdf` output without broken scripts |
| [`genoffice`](https://github.com/itlinekft/genoffice) & [`wordcraft`](https://github.com/itlinekft/wordcraft) | Open-source AI office suite with CLI + agent skill (`genoffice`) and clean-room Rust word processor (`wordcraft`) | Local, scriptable office document editing with clean agent ergonomics |
| [`aiplus-desktape`](https://github.com/itlinekft/aiplus-desktape) | Control desktop apps that have **no API**: record an agent's UI clicks as a YAML tape, then replay and verify deterministically with **zero model tokens** (also exports captioned videos) | Legacy Windows/macOS desktop software (ERP, invoicing, installers) must be automated or end-to-end tested reliably |
| [`aiplus-pilota`](https://github.com/itlinekft/aiplus-pilota) | Profiles letting Claude drive existing desktop applications through their own UI via `desktape` | Pairing Claude with API-less desktop software using repeatable UI profiles |

## Decision shortcuts

- **Just starting with Claude Code on Windows?** You don't need `set-core` on day one. Start with `CLAUDE.md` + OpenSpec + a plugin repo (like `aiplus-plugins`'s layout) + [`@blackbelt-technology/pi-dashboard-kb`](kb-search-options.md) for Markdown search.
- **Want zero-token UI replay for a legacy desktop app?** Look at `aiplus-desktape`.
- **Want Hungarian dictation or live meeting notes in Claude Code?** Look at `set-copilot` (or `AI+ Meeting Asszisztens` for non-developer teammates on Windows/macOS).
- **Running 5+ repos in parallel on Linux/macOS?** Install `set-core` + `set-claude-handoff` + `set-agent-comm`.
