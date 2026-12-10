#!/usr/bin/env bash
set -euo pipefail

# Single source of truth for repository quality gates.
# Usage:
#   ./scripts/gate.sh        # local pre-commit mode
#   ./scripts/gate.sh --ci   # CI mode

MODE="local"
if [[ "${1:-}" == "--ci" ]]; then
  MODE="ci"
fi

echo "==> [gate] mode: $MODE"

# 1. Secret / leak scan (local staged diff)
if [[ "$MODE" == "local" ]]; then
  if command -v set-leakscan >/dev/null 2>&1; then
    echo "==> [gate] running set-leakscan --staged"
    set-leakscan --staged
  elif command -v gitleaks >/dev/null 2>&1; then
    echo "==> [gate] running gitleaks protect --staged"
    gitleaks protect --staged --no-banner
  else
    echo "WARN: neither set-leakscan nor gitleaks found on PATH — install one before pushing." >&2
  fi
fi

# 2. OpenSpec strict validation (if initialized)
if [[ -d "openspec" ]] && command -v openspec >/dev/null 2>&1; then
  echo "==> [gate] running openspec validate --all --strict"
  openspec validate --all --strict
fi

# 3. Project check command (Node example; replace for Python/Go/Rust)
if [[ -f "package.json" ]] && grep -q '"check"' package.json; then
  echo "==> [gate] running npm run check"
  npm run check
fi

echo "==> [gate] PASS"
