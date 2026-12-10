# Claude Code Setup — Surfaces, Team Orgs, Plugins, and Windows Caveats

## 1. Chat vs. Cowork vs. Claude Code

Many teams stall because everyone mixes daily work and system building in the same place:

| Surface | Best for | Where skills/plugins come from |
|---|---|---|
| **Claude Chat** | Quick Q&A, drafting, reviewing uploaded docs | Account-level skills/projects (uploaded ZIPs or org-provisioned) |
| **Claude Cowork** (in Desktop) | Daily business workflows with connectors (Drive, Gmail, MCPs) and local folders | Account / Team organisation plugins |
| **Claude Code** (Desktop Code tab or CLI) | Building & maintaining code, skills, plugins, MCP servers, OpenSpec docs, git repos | Local project `.claude/`, user `~/.claude/`, and installed marketplaces |

**Key boundary:** a plugin installed via Claude Code CLI is **not** automatically added to your Claude Chat/Cowork account. For teams on **Claude Team**, develop plugins in a private GitHub repository using Claude Code, then distribute them to colleagues through the Team organisation's plugin settings (Sync from GitHub).

## 2. Plugin & marketplace repository layout

Keep one repository per domain or company, with multiple role-based plugins inside:

```
my-company-plugins/
  .claude-plugin/
    marketplace.json              # lists all plugins in this repo
  CLAUDE.md                       # project workflow & rules
  openspec/                       # living specs & changes
  external/                       # reference corpora / legacy exports (read-only)
  plugins/
    shared-rules/
      .claude-plugin/plugin.json  # MUST bump `version` on every release!
      skills/
    sales-ops/
      .claude-plugin/plugin.json
      skills/
    finance-ops/
      .claude-plugin/plugin.json
      skills/
```

### Rules that prevent surprises
- **One recurring process = one skill** (not one skill per checklist row). Aim for tens of well-scoped skills, never 300.
- **Name skills `verb-object`** and write a crisp `description` stating *when* to trigger (only names and descriptions load into the ~1% startup budget).
- **Always bump `version` in `plugin.json`** on updates — custom marketplaces have auto-update off by default, and unchanged versions leave colleagues stuck on stale copies.
- **Do not store a git repository inside Google Drive / OneDrive sync folders.** Sync clients corrupt `.git` internals; GitHub is the cloud backup and sync layer, while Drive stays for business files.

## 3. Account & Team plan gotchas

- **Personal-to-Team migration works only on the same email address** (`Settings → Account → Close your personal account → Bring what you can`). There is **no import** for exported Claude JSON archives — always export/back up important chats before migrating, and check which email owns which subscription.
- **Chrome extension (`Claude in Chrome`)** only bridges to a browser profile signed into the **same** Claude account as Desktop. Use separate Chrome profiles if you have both a personal and a company Claude account.
- **Scheduled tasks:** Cloud routines run while your PC is off (from a fresh git clone, no local files). Desktop local scheduled tasks require Desktop open and the PC awake. Prove every workflow manually first (*measurable before automatic*).

## 4. Windows-specific caveats

- **No native sandboxing on Windows** — Claude Code sandboxing requires WSL 2. Be extra conservative with permission modes on native Windows.
- **Git for Windows** is strongly recommended (enables Git Bash and git worktrees; without it Claude Code falls back to PowerShell).
- **Desktop does not read your PowerShell profile** — put `PATH` additions into Windows User Environment Variables.
- **Avoid accented characters and spaces** in the local repository path (e.g. `Documents\Claude_projects\my-repo`).
- **Node.js** is only needed if you run OpenSpec, Node-based hooks, or Node MCP/KB tools (Claude Desktop's Code tab bundles Claude Code itself).
