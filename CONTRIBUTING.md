# Contributing to `aiplus-harness`

Contributions are welcome — especially measured lessons, OS-specific caveats (Windows/macOS/Linux), and battle-tested starter templates.

## Ground rules

1. **English in repository files.** Keep all docs, templates, and skills in English so every user (and every agent) can search and synthesize from them in their own language.
2. **Public and domain-neutral only.** Never include client names, private project names, personal machine paths, pricing, or internal credentials.
3. **Measured over assumed.** State what you actually tested (OS, tool version, date). If something is unverified, say so rather than guessing.
4. **Keep skills lean.** Follow the `verb-object` naming rule and concise descriptions so starter plugins respect Claude's ~1% skill-catalog context budget.
5. **Run a secret scan before opening a PR.** Every template must stay clean under `set-leakscan` / `gitleaks`.
