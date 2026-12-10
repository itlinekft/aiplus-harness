# Synthesis Prompts

Clone this repository into `external/aiplus-harness/` inside your project (or upload its Markdown files into a Claude Project), then paste the prompt that matches what you need. Claude will reply in your language.

---

## Prompt 1 — Audit my setup and design a tailored harness

```text
Read external/aiplus-harness/CLAUDE.md and browse its chapters (01-methodology through 04-dictation-and-meetings).
Inspect my current repository (README, CLAUDE.md, .claude/, openspec/, package.json or scripts if present).

Follow the interview protocol in external/aiplus-harness/CLAUDE.md:
1. Ask me the missing context questions (OS, Claude plan/surface, team shape, repo state, main pain points) in a short numbered list.
2. Once I answer, synthesize a phased 3-tier harness plan tailored specifically to my environment — do NOT dump tools that don't fit my OS or team size.
3. Wait for my approval before creating or editing any files.
```

---

## Prompt 2 — Bootstrap OpenSpec and the 5-layer gate model

```text
Read external/aiplus-harness/01-methodology/openspec-and-gates.md and external/aiplus-harness/02-claude-code-setup/secrets-and-safety.md.
Inspect this repository's current tooling, test commands, and git hooks.

Propose a concrete plan to add:
1. A single `scripts/gate.sh` (or OS-appropriate equivalent) combining secret scanning, OpenSpec strict validation, and our existing check/test command.
2. The 5-layer enforcement wiring (Claude PreToolUse + Stop hooks, .githooks/pre-commit + pre-push, and CI workflow).
3. A minimal `CLAUDE.md` section documenting the gates and setup command.

Show the exact file list and check commands first; wait for my confirmation before writing files.
```

---

## Prompt 3 — Reverse-spec existing code or legacy plugins into an OpenSpec baseline

```text
Read external/aiplus-harness/01-methodology/openspec-and-gates.md and external/aiplus-harness/03-ecosystem/pi-dashboard-and-plugins.md (specifically the reverse-spec-from-code pattern).

Analyze our existing code / legacy plugins in <PATH_TO_CODE_OR_EXTERNAL_FOLDER>:
1. Produce a concise inventory table: current capabilities, entry points, rules/constraints, overlaps or conflicts, and any hardcoded paths or secrets found (mask sensitive values — never print raw credentials).
2. Propose an initial `openspec/specs/` capability breakdown (one folder per cohesive capability, short 1-line summary each).
3. Wait for my approval before writing the baseline spec files.
```

---

## Prompt 4 — Set up local Markdown KB search for this repo

```text
Read external/aiplus-harness/03-ecosystem/kb-search-options.md and external/aiplus-harness/03-ecosystem/pi-dashboard-and-plugins.md.

Check my OS and installed runtimes (Node version, Python, `kb`, `set-kb`).
Recommend the best local KB search option for this repository's documentation and `openspec/` folders, and draft:
1. Which directories should be indexed (and which excluded, e.g. raw logs / .set/ / node_modules).
2. The install and index commands.
3. A short instruction block for `CLAUDE.md` telling future sessions when to query the KB instead of grepping blindly.
4. A starter 10-question golden evaluation list based on our real docs so we can measure retrieval quality.
```

---

## Prompt 5 — Add session handoff and context hygiene rules

```text
Read external/aiplus-harness/01-methodology/context-and-handoff.md.

Inspect this repository and create a tailored `.claude/handoff.profile.md` (without installing heavy automation yet):
1. Define what "state" means in this repo in one short paragraph.
2. List only real, verified probe commands from this repo (tests, git status, build/lint — verify each command exists, guess nothing).
3. List any gitignored paths that must never be forgotten across a `/clear`.
4. Add a concise "Context & Model Hygiene" note to `CLAUDE.md` (when to use Opus vs. Sonnet, the ~400k token reset habit, and the 200-line `MEMORY.md` cap).
```
