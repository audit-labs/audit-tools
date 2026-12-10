# Contributing

Contributions are welcome: new audit scripts and queries, fixes, documentation,
and testing against other environments.

## Setup

```bash
git clone https://github.com/audit-labs/audit-tools
cd audit-tools
python -m venv .venv && source .venv/bin/activate
pip install -e ".[dev]"
```

## Checks

CI runs these on every pull request. Run them before you push:

```bash
ruff check .
ruff format --check .
python -m pytest
```

Tests must run offline. Stub network-bound collectors as the existing tests in
`tui/tests/` do.

## Guidelines

- Collectors are read-only. Never call an API that changes state.
- Never write tokens or passwords to output files or logs.
- A failing check should report its error and let the rest of the run continue.
- Put new procedures in the matching directory (`applications/`, `databases/`,
  `os/`) and add a short README describing what each script collects and the
  permissions it needs.
- Add an entry under `## [Unreleased]` in `CHANGELOG.md` for user-facing changes.

## Pull requests

1. Fork the repository and create a branch: `git checkout -b my-feature`
2. Commit your changes with a clear message.
3. Push the branch and open a pull request against `main`.
