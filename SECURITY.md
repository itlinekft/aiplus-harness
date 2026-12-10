# Security Policy

## Scope

`aiplus-harness` is a public documentation, template, and starter-skill repository. It does not ship runtime credentials, hosted services, or customer data.

## Reporting a security issue

If you spot an unsafe hook template, a command-injection risk in a starter script, or accidentally committed sensitive information:

1. **Do not** open a public issue containing sensitive material.
2. Contact the maintainers privately via [ITLine Kft.](https://www.itline.hu/) or GitHub private vulnerability reporting (Security Advisories) once enabled on the repository.

## Guidelines for users adapting these templates

- Never commit real `.env` files, passwords, API keys, or customer data into any repository.
- Run a secret scanner (`set-leakscan` or `gitleaks`) in both Claude `PreToolUse` hooks and git `pre-commit` hooks before pushing.
- Treat `bypass permissions` mode as temporary and unsafe on native Windows (no OS sandbox).
