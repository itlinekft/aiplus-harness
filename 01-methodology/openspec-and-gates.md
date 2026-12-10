# OpenSpec, Five-Layer Gates, and Review Roles

## 1. OpenSpec as the unit of work

Chat history is a terrible specification store — decisions vanish when sessions clear or accounts change. [OpenSpec](https://github.com/Fission-AI/OpenSpec) keeps intent, design, and tasks in plain Markdown files inside the repository:

```
openspec/
  config.yaml
  specs/<capability>/spec.md      # living source of truth for what exists
  changes/<change-id>/
    proposal.md                   # why + scope + risks
    specs/                        # delta specs
    design.md                     # architecture & decisions
    tasks.md                      # concrete checklist
```

Standard lifecycle:
`propose → review plan → apply (in small committed groups) → verify → code/security review → archive`

**Working on existing code without specs?** Don't start from zero. Use a reverse-spec pass (see `reverse-spec-from-code` in `pi-agent-dashboard/packages/openspec-workflow` or Prompt #3 in `05-synthesis-prompts/`) to turn existing code or legacy plugins into an initial `openspec/specs/` baseline before changing behavior.

## 2. The five-layer gate model

Define **one single gate script** (e.g. `scripts/gate.sh`) as the repository's definition of "done". Typical steps inside it:

1. **Secret / leak scan** (staged diff locally, e.g. `set-leakscan --staged` or regex/gitleaks check)
2. **Spec validation** (`openspec validate --all --strict`)
3. **Project checks** (`npm run check` / `pytest` / typecheck + unit tests)

Enforce that same gate at five layers so neither a hurried model nor a hurried human can slip past it:

| Layer | Mechanism | What it stops |
|---|---|---|
| 1. Claude `PreToolUse` (Bash) | `.claude/hooks/leakscan-gate` | Running `git commit` or `git push` when a secret or forbidden path is staged (fail-closed) |
| 2. Claude `Stop` | `.claude/hooks/stop-gate.sh` | Ending a turn while modified specs or tests are invalid |
| 3. Git `pre-commit` | `.githooks/pre-commit` → `scripts/gate.sh` | Committing broken code, invalid specs, or leaks |
| 4. Git `commit-msg` / `pre-push` | `.githooks/` | Leaking messages or pushing unverified refs |
| 5. CI | `.github/workflows/gate.yml` | Merging a PR that bypassed local hooks |

Setup once per fresh clone: `git config core.hooksPath .githooks`. Never bypass gates with `--no-verify` — fix the finding.

## 3. Specialized review roles (read-only)

Do not ask the same session that wrote the code to rubber-stamp it. Separate review into cheap, read-only passes with clear verdicts (`GO` / `NO-GO`):

| Review pass | When | What it checks |
|---|---|---|
| **Adversarial plan review** (2 lenses: against real code + against repo rules) | Before `apply` | Contradictions with existing code, missing edge cases, unverified assumptions |
| **UX & navigation review** | Before `apply` (UI changes) | Entry/exit paths, empty/error states, narrow & wide viewports |
| **Inner-loop code review** | Before commit | Correctness, simplicity, edge cases, severity-labelled findings (`review-code` / `doubt-driven-review`) |
| **Merge review** (Code + Test + Security) | Before merge / release | Diff soundness, test coverage of failure modes, auth/injection/secret exposure |
| **Cold reader** | Client docs, onboarding, installers | A fresh agent with zero insider context plays the real reader (given only the deliverable + a brief of what that reader already knows) |
| **Efficiency review** | Periodically after archived changes | Commits, re-runs, token spend by model — names the single costliest habit to fix next |
