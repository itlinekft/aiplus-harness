# Knowledge Base (KB) Search Options

Agents waste tens of thousands of tokens grepping large documentation trees or re-reading long specs. A local full-text / heading-aware KB gives Claude targeted chunks in milliseconds.

Pick the option that matches your OS and user group:

| Option | Best for | OS support | How Claude uses it | Source |
|---|---|---|---|---|
| **`kb` (`@blackbelt-technology/pi-dashboard-kb`)** | Developers & teams with Markdown docs / OpenSpec / wikis — **especially on Windows** | Windows, macOS, Linux (requires Node with `node:sqlite`, zero native deps) | CLI (`kb search "..."`) via Bash, or wrapped as a lightweight skill/MCP | [`BlackBeltTechnology/pi-agent-dashboard`](https://github.com/BlackBeltTechnology/pi-agent-dashboard/tree/main/packages/kb) (MIT) |
| **`set-kb` (part of `set-core`)** | Developers already running the `set-core` fleet | Linux, macOS | CLI (`set-kb search`, `set-kb get`) **and** native `set-core` MCP tools (`kb_search`, `kb_get`) | [`tatargabor/set-core`](https://github.com/tatargabor/set-core) (MIT) |
| **`AI+ Kereső` (AI+ Search)** | Non-developer business users searching **scanned PDFs, Word, Excel, and office folders** | Windows 11 & macOS (Claude Desktop / Cowork) | Installed from the `itlinekft/aiplus-plugins` marketplace | [`itlinekft/aiplus-plugins`](https://github.com/itlinekft/aiplus-plugins) |

## Practical guidance

1. **Don't index raw chat transcripts blindly.** Index curated specs (`openspec/specs/`), architecture docs (`docs/`), ADRs, and meeting summaries — raw logs dilute search precision.
2. **Keep an `external/` corpus folder.** Drop reference specs, API docs, or legacy exports into `external/` and index them as read-only reference material so Claude checks facts instead of guessing from memory.
3. **Evaluate retrieval before trusting it.** If you build a serious docs KB, create a small 15–30 item golden query file (`{"q": "...", "expect": "path"}`) and run `kb eval` whenever you change folder structure or chunking.
4. **Windows teams:** prefer `@blackbelt-technology/pi-dashboard-kb` for Markdown/code docs and `AI+ Kereső` for office/scanned files; `set-kb` currently targets Linux and macOS.
