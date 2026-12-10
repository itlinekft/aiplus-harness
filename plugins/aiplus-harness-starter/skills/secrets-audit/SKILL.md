---
name: secrets-audit
description: Use before a first git push, when importing legacy files into external/, or when the user asks to check a repository and its git history for passwords, API keys, tokens, or personal paths.
---

# Repository Secrets Audit

Scan both the working tree and git history for credentials, tokens, and personal machine paths without printing raw secret values.

## Procedure

1. **Scan tracked and untracked files** (especially `external/`, `.env*`, task sheets, and config files) for:
   - Passwords, PINs, basic-auth URLs, private keys (`BEGIN ... PRIVATE KEY`).
   - API keys, bearer tokens, webhook URLs, session cookies.
   - Hardcoded personal paths (`/Users/<name>/`, `/home/<name>/`, `C:\Users\<name>\`).
2. **Scan git history** (`git log --all -p` / `git rev-list --all`) if commits already exist, because deleting a secret in a later commit does not remove it from history.
3. **Mask every finding in your report:** show file path, line number, finding type, and at most the first and last 2 characters + total length. **Never echo raw passwords or keys into chat.**
4. **Deliver a concrete cleanup plan:**
   - Files to sanitize or gitignore.
   - Credentials that must be rotated immediately (anything already pushed or committed).
   - Recommended storage (OAuth connectors, shared password vault + Access Matrix, gitignored `.env` with `.env.example`).
5. **Do not delete files, rewrite git history, or push** without explicit user confirmation.
