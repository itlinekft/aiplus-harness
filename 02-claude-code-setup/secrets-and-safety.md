# Secrets, Permissions, and Safety

## 1. Never put credentials in project files or prompts

A common early mistake is pasting logins, API keys, or portal passwords into a task sheet, Markdown doc, or `.env` inside a shared repository.

**Why `permissions.deny` is not enough:**
Rules like `Read(./.env)` block direct `Read` calls, but search tools can still be best-effort, and anything Claude ever reads enters session transcripts in plain text. The only safe rule is **no secrets in the repository or task sheets at all**.

### Where credentials actually belong
- **SaaS connectors (Drive, Gmail, GitHub, etc.):** OAuth sign-in managed by Claude / the connector itself — Claude never sees your password.
- **Team portal logins:** a shared password manager (e.g. Bitwarden, 1Password) with role-based vaults + a simple **Access Matrix** (system · who has access · auth method · where stored).
- **Developer API keys (`.env`):** strictly gitignored, mode `0600` on Unix, with a committed `.env.example` containing placeholder names only.
- **Automated test logins:** never typed by an LLM or stored in chat; use a dedicated local vault/runner (such as a devauth wrapper) that injects credentials outside model context.

## 2. Fail-closed leak scanning

Install automated scanning before the first push, especially on public repositories — and even on private ones so passwords never enter git history:

- **`set-leakscan`** (from [`set-core`](https://github.com/tatargabor/set-core)): scans staged diffs, commit messages, and pushes for credentials, client/deny-list terms, and personal absolute paths (`/home/<user>/...`, `C:\Users\<user>\...`).
- **Wire it at three points:** Claude `PreToolUse` hook (blocks `git commit`/`git push` before it runs), git `pre-commit`, and git `pre-push`.
- **If a secret already landed in git history:** simply deleting it in a new commit does **not** remove it from history. Rotate the exposed credential immediately, then rewrite/clean history before sharing the repo.

## 3. Permission modes (`bypass permissions`)

- Turning on `bypass permissions` temporarily during guided setup may feel convenient, but **do not leave it on**, especially on native Windows where there is no OS sandbox.
- Prefer explicit allow-lists for safe read-only commands and scoped project paths, while keeping destructive commands (`rm`, `git push --force`, external writes, payments, emails) gated by human confirmation.
- **Make destructive targets literal:** inspect and print the exact path before deleting or checking out, rather than running dynamically computed shell expansions.
