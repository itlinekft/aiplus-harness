# Team Access Matrix (Template)

> Keep this table in your internal documentation — **never write real passwords, PINs, or API keys into this file.** It records *who* has access, *how* they authenticate, and *where* the credential is stored.

| System / Tool | Owner | Who needs access | Access level | Auth method (OAuth / Vault / API key) | Credential location | Claude access |
|---|---|---|---|---|---|---|
| Example: Google Workspace | Ops Lead | All staff | Role-based | OAuth connector | Per-user account | Connector (no password shared) |
| Example: Webshop Admin | Ops Lead | Ops + Sales | Read / Write | Shared Vault + 2FA | Password Manager → `Ops` vault | MCP read-only first; writes need approval |
| Example: Accounting / ERP | Finance Lead | Finance only | Restricted | Shared Vault + 2FA | Password Manager → `Finance` vault | Never auto-pays; read/draft only |
| Example: GitHub Organisation | Tech Owner | Builders only | Private repo | Individual GitHub + 2FA + SSH | Per-user SSH key | Local Claude Code via git |

## Minimum hygiene checklist

- [ ] Zero passwords or API keys in task sheets, Markdown docs, or git history.
- [ ] Every team member has their own named login (no shared anonymous admin where avoidable).
- [ ] Two-factor authentication (2FA) enabled on GitHub, Claude Team, email, and banking/ERP portals.
- [ ] Offboarding rule: revoking a departing colleague's access updates every row in this table the same day.
