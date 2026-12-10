# Harness Principles — From Blind Orchestration to Supervised Speed

Most teams start AI coding with one of two extremes: either an unguided chat window, or a heavy "spec in, autonomous app out" orchestrator. Both break down on real production repositories.

What holds up in daily multi-project work is a **harness**: the lightweight tooling, gates, and state conventions that let one person steer multiple Claude Code (or `pi`) sessions cleanly without losing context, leaking data, or drowning in noise.

## Five measured failure modes a harness solves

1. **The human is the bottleneck, not token speed.** A question or permission prompt sitting idle in an unseen terminal wastes hours; relaying prompts and grouping decisions fixes more latency than a faster model.
2. **Context rot beats model intelligence.** After ~350–400k tokens (or a forced compaction), sessions stay confident while silently dropping earlier constraints and open threads.
3. **Prose rules are advisory; hooks are constraints.** Writing "never commit secrets" in `CLAUDE.md` fails under pressure. A PreToolUse hook + git `pre-commit` gate fails closed every time.
4. **Unchecked memory subsystems poison sessions.** Automatic "sentiment" or "auto-memory" extractors often inject false alarms (measured in `set-core`: 168 of 187 injected memory lines were false "user frustrated" flags triggered by exclamation marks). Keep persistent memory small, explicit, and human-curated.
5. **Tools nobody calls add drag.** Audit hooks, slash commands, and skills periodically. Dead hooks burn turns on every repo; bloated skill descriptions crowd out useful skills from the context budget.

## Three core disciplines

### 1. Evidence discipline
A factual claim ("tests pass", "file exists", "config is valid", "zero secrets") must be backed by the actual command run in the current state. Unmeasured fields are written as `not measured`, never guessed.

### 2. Fresh agents over endlessly resumed agents
Every turn of a long-lived agent re-reads its full conversation history. Put durable state in files (specs, handoff sheets, decision logs) and spawn a fresh agent with a short written brief whenever a session passes ~150–400k tokens, ~60 tool calls, or a work boundary.

### 3. Separate building from operating
For business teams, keep two clear surfaces:
- **Build surface (Claude Code + GitHub):** authoring skills, plugins, scripts, MCP servers, and specs — versioned and gated.
- **Work surface (Claude Cowork / Chat):** running the published plugins for daily operations.
