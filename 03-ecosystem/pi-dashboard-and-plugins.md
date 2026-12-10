# PI Dashboard & Reusable Skill Packages

[`BlackBeltTechnology/pi-agent-dashboard`](https://github.com/BlackBeltTechnology/pi-agent-dashboard) (MIT license) is an open-source multi-agent dashboard and plugin suite built for [pi](https://github.com/badlogic/pi-mono) — with a pre-built Electron desktop app (macOS, Linux, Windows) and 40+ modular packages under `packages/`.

Even if your primary tool is **Claude Code**, many of its packages are **pure-skill Markdown packs** or **standalone Node CLIs** that transfer directly into a Claude Code workflow.

## High-value packages to borrow or adopt

### 1. Local Knowledge Base (standalone Node CLI — works on Windows, macOS, Linux)
- **`@blackbelt-technology/pi-dashboard-kb`** (`packages/kb`):
  Directory-based SQLite/FTS5 knowledge base over Markdown files. Structural heading chunking, Tier-1 heading graph, content-hash incremental indexing, near-duplicate dedup, BM25F ranking, and retrieval evaluation (`kb eval`). **Zero runtime dependencies** (built on Node's built-in `node:sqlite`).
  ```bash
  npm install -g @blackbelt-technology/pi-dashboard-kb
  kb search "how does authentication work"
  ```
- **`kb-extension` & `kb-plugin`**: exposes `kb_search`, `kb_get`, `kb_neighbors` and auto-reindexes on Markdown edits.

### 2. Pure-skill engineering & OpenSpec packs (directly adaptable to Claude Code)
All of these live as plain `SKILL.md` directories with no runtime lock-in:

| Package | Standout skills | Why it matters |
|---|---|---|
| `openspec-workflow` | `reverse-spec-from-code`, `spec-coherence-check`, `pre-scaffold-openspec-coherence-check` | Backfill OpenSpec specs from legacy spec-less code; catch stale/conflicting proposals before coding |
| `authoring-toolkit` | `skill-creator`, `skill-to-subagent`, `session-to-guideline`, `faq-mine` | Turn a successful JSONL session transcript into a repeatable Markdown playbook; mine docs into a FAQ |
| `eng-disciplines` | `interview-me`, `doubt-driven-review`, `review-code`, `code-simplification`, `security-hardening`, `systematic-debugging`, `scenario-design` | Orthogonal engineering habits (pre-spec intent interview, inline pre-commit review, ISTQB edge-case design) with triggers tuned not to collide with OpenSpec |
| `distill-session-knowledge` / `session-distiller` | Offline JSONL session miner | Extracts verified skills, docs, and memory items from past agent transcripts instead of letting lessons rot in logs |
| `anti-slop` + `mockup-loop` + `frontend-patterns` | Mechanical anti-slop checklist, Playwright breakpoint screenshot loop, Tailwind/shadcn/a11y/Zod patterns | Prevents generic AI-looking frontends ("AI purple", Inter everywhere, fake screenshots) and verifies real layouts across breakpoints |

### 3. Operational & media tools worth knowing
- **`context-budget`**: measures the real provider payload per turn and attributes tokens to system prompt blocks, skills, and tool schemas — proves a context trim actually worked.
- **`cost-estimator`**: software effort & ROI estimator (Use Case Points + COCOMO II + Monte Carlo) comparing human-only vs. AI-assisted vs. agentic-HITL delivery modes.
- **`video-transcription`**: standalone Soniox async CLI that turns local video/audio into speaker-diarized SRT subtitles with chunking and idempotent re-runs.
- **`document-converter`**: bidirectional converter (ingest office files to provenance-stamped Markdown for KB; generate templated DOCX/PDF with diagrams).
- **`automation-plugin` & `quota-plugin`**: scheduled background agent runs with a triage inbox, and multi-provider subscription quota visibility.

## How to adapt a `pi` pure-skill to Claude Code

1. Copy the skill folder (`SKILL.md` + any supporting references) into `.claude/skills/<skill-name>/` (or into your plugin's `skills/` directory).
2. Check frontmatter (`name` and `description`) so the trigger phrasing fits your repo and does not clash with your OpenSpec commands.
3. Replace any `pi`-specific tool names (e.g. `kb_search` vs. `set-kb` CLI) with the equivalent command available in your Claude Code setup.
4. Keep the upstream MIT `NOTICE` / attribution when redistributing.
