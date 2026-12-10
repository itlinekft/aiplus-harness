# aiplus-harness

A public, agent-readable **idea, pattern, and source library** for building a practical AI workflow around **Claude Desktop (Code + Cowork)**, Claude Code, OpenSpec, local knowledge bases, dictation, and desktop automation.

> **What this repository is really for:** it is **not** a heavy framework you have to install. Its core purpose is for **your own Claude agents to read it and synthesize ideas, patterns, ready-made tools, and references** tailored to your actual work.

## Who this is for

- **Primary audience — office builders using Claude Desktop:** founders, operations leads, analysts, and small teams who build skills, plugins, and business workflows in **Claude Desktop** (using the **Code** tab to build and **Cowork** to operate). Start with [`02-claude-code-setup/claude-desktop-guide.md`](02-claude-code-setup/claude-desktop-guide.md).
- **Teams growing beyond Desktop (optional):** whenever you want to go further — terminal Claude Code, automated gates, local Markdown KB search, multi-session fleet management (`set-core` SET fleet), inter-agent messaging, or `pi-agent-dashboard` — the next rungs of the ladder are documented right here so your agent can pull them in on demand.

It distills what ITLine Kft. and the `set-*` / `aiplus-*` / `pi-agent-dashboard` communities actually run in daily work — written so **both humans and Claude** can mine it for solutions.

## Four ways to use this repository

1. **As an `external/` corpus in Claude Code (recommended for teams):**
   ```bash
   git clone https://github.com/itlinekft/aiplus-harness.git external/aiplus-harness
   ```
   Open Claude Code in your repository and paste Prompt #1 from [`05-synthesis-prompts/README.md`](05-synthesis-prompts/README.md) — **ask in your own language** (English, Hungarian, German, etc.). Claude reads [`CLAUDE.md`](CLAUDE.md), interviews you about your stack and team, and synthesizes only the parts that fit.
2. **As a Claude Code plugin marketplace (live starter skills):**
   Add this repository as a marketplace in Claude Code to install `aiplus-harness-starter` (`synthesize-harness`, `session-handoff-starter`, `secrets-audit`), or inspect [`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json) and [`plugins/aiplus-harness-starter/`](plugins/aiplus-harness-starter/) as a reference layout.
3. **As a Claude Project knowledge base:**
   Upload the Markdown files from `01-` through `05-` (plus `CLAUDE.md`) into a Claude Project and ask Claude in your own language to design your workflow, plugin structure, or review gates.
4. **Copy-paste starter templates:**
   Grab ready-to-use files from [`templates/`](templates/) (`CLAUDE.md.template`, `handoff.profile.md.template`, `scripts/gate.sh`, `githooks/pre-commit`, `github/workflows/gate.yml`, `access-matrix.md`).

## Contents

| Path | What it covers |
|---|---|
| [`CLAUDE.md`](CLAUDE.md) | Instructions for Claude on how to synthesize a tailored setup from this repo |
| [`01-methodology/`](01-methodology/) | Harness principles, OpenSpec + 5-layer gates, review roles, context & handoff discipline |
| [`02-claude-code-setup/`](02-claude-code-setup/) | **Claude Desktop Builder's Guide (start here)**, Chat vs. Cowork vs. Code, Team orgs, plugins, secrets & Windows caveats |
| [`03-ecosystem/`](03-ecosystem/) | Public `set-*` and `aiplus-*` tools, `pi-agent-dashboard` packages & skills, and Markdown KB search options |
| [`04-dictation-and-meetings/`](04-dictation-and-meetings/) | Built-in `/voice` vs. `set-copilot` (Soniox / Whisper) vs. `AI+ Meeting Asszisztens`, consent & privacy |
| [`05-synthesis-prompts/`](05-synthesis-prompts/README.md) | Copy-paste prompts to audit, bootstrap, reverse-spec, and add KB search to your own project |
| [`plugins/aiplus-harness-starter/`](plugins/aiplus-harness-starter/) | Working Claude Code plugin (`synthesize-harness`, `session-handoff-starter`, `secrets-audit`) + marketplace manifest |
| [`templates/`](templates/) | Drop-in `CLAUDE.md`, handoff profile, `gate.sh`, git pre-commit hook, GitHub Actions CI workflow, and Team Access Matrix |

## Guiding stance

- **Harness over blind autonomy.** Most real bottlenecks are human supervision, context rot, and accidental leaks — not raw code generation speed.
- **Deterministic gates over polite reminders.** If an agent must never commit a secret, ship broken specs, or overwrite a hand-edited file, enforce it in a hook or script, not only in prose.
- **Measured over assumed.** Every threshold and tool choice here comes from daily multi-project use; treat defaults as starting points and measure in your own repo.

## License

MIT — see [`LICENSE`](LICENSE). Third-party tools and skills linked or referenced here keep their own licenses (noted per package).
