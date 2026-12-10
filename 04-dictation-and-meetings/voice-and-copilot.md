# Voice Dictation and Live Meeting Copilots

Speaking prompts and capturing meeting context directly into your project removes huge amounts of typing friction — especially when planning or reviewing complex specs.

## 1. Choosing the right dictation tool

| | Claude Code built-in `/voice` | [`set-copilot`](https://github.com/tatargabor/set-copilot) (MIT) | `AI+ Meeting Asszisztens` |
|---|---|---|---|
| **Best for** | Short English prompts on a Claude.ai plan | Developers dictating in **Hungarian or 60+ languages**, long prompts, or live meeting copilot in Claude Code | Non-developer business users in Claude Desktop / Cowork |
| **Languages** | ~20 languages (no Hungarian) | 60+ via [Soniox](https://soniox.com) WebSocket, or offline local `whisper-cpp` | 60+ via Soniox |
| **Length** | 2 min cap, stops after 15s silence | Long sessions (`/ds 10`); pauses do not cut you off | Full calls (hours) |
| **Audio sources** | Mic only | Mic **+** system audio (both sides of a call) | Mic **+** system audio |
| **KB cross-check** | None | Flags contradictions against your project KB live inside your Claude Code session | Live private prompts + shared agenda/flow board |

## 2. Quick setup: `set-copilot` (Linux / macOS)

Install once globally so `/ds` (start dictation) and `/dd` (stop) work in every repo:

```bash
npm i -g github:tatargabor/set-copilot
set-copilot init --global
```

Add `SONIOX_API_KEY=...` to `~/.config/set-copilot/.env` (mode `0600`), or configure `"sttBackend": "whisper"` for offline transcription. Always verify real audio signal before a call:

```bash
npx set-copilot doctor
```

**macOS gotcha:** Microphone permission belongs to the enclosing app (Terminal, iTerm, Zed, VS Code), not `sox`. Grant it in *System Settings → Privacy & Security → Microphone* and restart the app. System audio capture requires BlackHole.

## 3. Meeting capture hygiene (non-negotiable)

1. **Explicit consent at minute 0:** before recording or transcribing a call, state clearly what is captured (e.g. text transcript only, no audio stored, whether the other party receives the transcript) and wait for a clear "yes".
2. **Verify speaker separation early:** check after 3–4 minutes that both `mic` and `system` channels are arriving (headset switches silently drop system audio).
3. **Never commit runtime scratch directories (`.set/`).** Copy only the clean, attributed transcript next to a human-readable `<YYYY-MM-DD>-meeting.md` summary.
4. **Redact before sharing or committing:** strip remote-desktop IDs, payment card talk, passwords, or private off-topic calls from archived transcripts.
5. **Isolate clients strictly:** never mix two different clients inside the same transcript archive or client dossier.
