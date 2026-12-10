# Security Policy

## Supported versions

Security fixes go into the latest release. Pin to a tagged release and upgrade
to pick up fixes.

| Version | Supported |
|---|---|
| 1.1.x | Yes |
| < 1.1 | No |

## Reporting a vulnerability

Do not open a public issue. Report it privately through
[GitHub security advisories](https://github.com/audit-labs/audit-tools/security/advisories/new).

Include the affected script or module, steps to reproduce, and the impact. You
should get an initial response within a week.

## Scope

These tools handle credentials (API tokens, AWS profiles, database logins) and
write audit evidence to disk. Issues of particular interest:

- Credentials written to output files, logs, or the terminal
- Collectors that make write calls where read-only access was expected
- Injection in SQL queries or shell scripts
