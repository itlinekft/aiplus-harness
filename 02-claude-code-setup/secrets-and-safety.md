# Secrets, Permissions, and Safety

## 1. The one-sentence rule

**Code, skills, and workflow rules live in Git. Secrets (passwords, API keys, tokens, cookies) never do — not even in a private repository.**

A private repository is not a vault: Git history retains deleted lines indefinitely, every team member clones a copy, and an AI session can pull committed files into its context and transcripts.

## 2. Four-layer placement matrix — what goes where

| Layer | What belongs here | What NEVER belongs here | Where it works |
|---|---|---|---|
| **1. Git repository** (versioned, shared) | Skills (`SKILL.md`), `CLAUDE.md`, templates, workflow rules, `.gitignore`, pre-commit gates, `.env.example` (variable names only, no values), `.mcp.json` using `${ENV_VAR}` placeholders only | Passwords, PINs, API keys, Bearer tokens, webhook secrets, `.env`, `credentials.json`, `*.key`, `*.pem`, personal machine paths (`C:\Users\<name>\...`, `/home/<user>/...`), real customer data dumps | Every developer + GitHub organisation + Claude Cowork (`Sync from GitHub`) |
| **2. Local `.env` file** (single machine only) | Developer API keys for local scripts and local MCP servers (gitignored, or stored outside the repo tree under `~/.config/<project>/` or `%USERPROFILE%\.<project>\`) | Human portal logins (banking, email, ERP admin), shared team passwords passed around by email or chat | **Claude Code + local scripts / local MCP only.** Note: Claude Cowork and Claude web cannot read a local `.env` |
| **3. Claude Connectors & MCP** (managed auth) | OAuth integrations (Drive, Gmail, Calendar, GitHub, SaaS connectors) and remote/org MCP servers configured once in the Claude UI or org admin | Hard-coded tokens or passwords pasted into skill files | **Chat, Cowork, and Claude Code** — the model never sees the underlying credential |
| **4. Password manager / OS keychain** (source of truth) | All team portal logins in role-based shared vaults, master copies of API keys, 2FA recovery codes, and a simple **Access Matrix** (system · who has access · read/write level · auth method · vault folder) | Spreadsheets, shared docs, task sheets, chat messages, or AI prompts | **Whole team** (e.g. Bitwarden or 1Password with browser extension) |

## 3. Options from day-one basics to zero-plaintext setups

Choose the simplest level that fits the team, and move up only when needed:

1. **Day-one team baseline (immediately usable for small teams):**
   - **Shared password manager** (Bitwarden Teams or 1Password Teams) with one vault per business area (e.g. purchasing, sales/support, finance, operations) aligned to the Access Matrix.
   - **Browser-based portals (ERP, accounting, couriers, banking):** the user signs in inside their own browser using the password manager; Claude works on the already signed-in tab without ever seeing the password.
   - **Cloud SaaS tools:** OAuth connectors in Claude Team / Desktop.
   - **Git hosting:** per-machine SSH key pairs (never password or plain-text PAT files) plus 2FA on every account, with recovery codes in the vault.

2. **Developer level (local scripts and local MCP servers):**
   - Commit `.env.example` with placeholder names only; keep real values in a gitignored `.env` (`chmod 600` on Unix) or outside the repo tree entirely.
   - Reference variables in `.mcp.json` as `${SERVICE_API_KEY}`, never literal values.
   - Scripts and MCP servers read credentials from environment variables at runtime so the model never needs to see the secret value.

3. **Zero-plaintext-on-disk level (when growing beyond local `.env` files):**
   - **Vault CLIs:** 1Password CLI (`op run --env-file=.env.tpl -- <cmd>`) or Bitwarden Secrets Manager (`bws run`) inject secrets straight from the vault into process memory — no plain-text key sits on disk.
   - **OS keychain:** Windows Credential Manager (DPAPI) or macOS Keychain for custom desktop helpers.
   - **Server-side MCP:** keep database and ERP credentials strictly on the server; team members authenticate to the MCP endpoint with their own scoped token or OAuth identity.
   - **Automated test logins:** never typed by an LLM or stored in chat; use a dedicated local vault/runner that injects credentials outside model context.

4. **CI/CD automation:**
   - Store keys needed by automated checks or builds in **GitHub Actions Secrets** (*Repo → Settings → Secrets and variables → Actions*), never in workflow YAML files.

## 4. Copyable starter templates

### `.gitignore` (minimum secret rules)

```gitignore
# Local secrets and credentials — never commit
.env
.env.*
!.env.example
*.key
*.pem
credentials.json
.mcp.local.json
secrets/
```

### `.env.example` (safe to commit — names only, no values)

```dotenv
# Copy to a gitignored .env (or outside the repo) and fill from the team password vault
CRM_API_KEY=
ERP_BASE_URL=https://erp.example.com
```

### Why `permissions.deny` is only a secondary guard

Adding `Read(.env)` or `Read(**/secrets/**)` to `.claude/settings.json` under `permissions.deny` is a useful extra friction layer so Claude does not accidentally open a local `.env` file. However, **it is not sufficient protection on its own**: search tools or shell commands may still read the file, and anything Claude reads enters session transcripts in plain text. Keep real secrets out of the repository and out of model context altogether.

## 5. Fail-closed leak scanning

Install automated scanning before the first push, especially on public repositories — and even on private ones so passwords never enter Git history:

- **`set-leakscan`** (from [`set-core`](https://github.com/tatargabor/set-core)): scans staged diffs, commit messages, and pushes for credentials, client/deny-list terms, and personal absolute paths (`/home/<user>/...`, `C:\Users\<user>\...`).
- **Wire it at three points:** Claude `PreToolUse` hook (blocks `git commit`/`git push` before it runs), git `pre-commit`, and git `pre-push`.
- **If a secret already landed in Git history:** simply deleting it in a new commit does **not** remove it from history. **Rotate the exposed credential in the target system first**, then rewrite/clean Git history before sharing the repo.

## 6. Three everyday rules for non-developer team members

1. **Never paste a password, PIN, or API key** into a Claude chat, prompt, skill file, or spreadsheet.
2. In task sheets and skills, write only a pointer: *"Sign in from the shared password vault (`<vault name>`)."*
3. If a secret is ever exposed in chat, a shared doc, or Git, treat it as compromised and change it immediately.

## 7. Permission modes (`bypass permissions`)

- Turning on `bypass permissions` temporarily during guided setup may feel convenient, but **do not leave it on**, especially on native Windows where there is no OS sandbox.
- Prefer explicit allow-lists for safe read-only commands and scoped project paths, while keeping destructive commands (`rm`, `git push --force`, external writes, payments, emails) gated by human confirmation.
- **Make destructive targets literal:** inspect and print the exact path before deleting or checking out, rather than running dynamically computed shell expansions.
