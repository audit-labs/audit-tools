<p align="center">
  <img src="docs/brand/banner.png" alt="audit-tools" width="100%">
</p>

<p align="center">
  <a href="https://github.com/audit-labs/audit-tools/actions/workflows/tests.yml"><img src="https://github.com/audit-labs/audit-tools/actions/workflows/tests.yml/badge.svg" alt="Tests"></a>
  <a href="https://github.com/audit-labs/audit-tools/actions/workflows/ruff.yml"><img src="https://github.com/audit-labs/audit-tools/actions/workflows/ruff.yml/badge.svg" alt="Ruff"></a>
  <a href="https://github.com/audit-labs/audit-tools/actions/workflows/codeql.yml"><img src="https://github.com/audit-labs/audit-tools/actions/workflows/codeql.yml/badge.svg" alt="CodeQL"></a>
  <a href="https://github.com/audit-labs/audit-tools/releases/latest"><img src="https://img.shields.io/github/v/release/audit-labs/audit-tools" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/python-3.10%20%7C%203.11%20%7C%203.12%20%7C%203.13-blue" alt="Python 3.10–3.13">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0--or--later-blue" alt="License: GPL-3.0-or-later"></a>
</p>

**Audit Tools** is a collection of open-source Python scripts, SQL queries, and
shell scripts for auditors, risk professionals, and data analysts who want to
automate common audit procedures and evidence collection.

- **Collectors** for GitHub, GitLab, and AWS that write one CSV per check plus a summary.
- **An interactive terminal UI** that walks you through an audit: pick a platform, enter connection details, choose checks, watch it run.
- **A query library** for MySQL, PostgreSQL, Oracle, MongoDB, and generic SQL, plus Linux OS checks.
- **Reproducible audit sampling** (random, systematic, stratified) with sample sizes and upper deviation limits that match the AICPA Audit Sampling guide tables.

Each script runs as-is or can be adapted to your environment.

<p align="center">
  <img src="docs/demo/demo.gif" alt="Running a GitHub audit in the terminal UI" width="900">
</p>

## Quick start

Requires Python 3.10 or later.

```bash
git clone https://github.com/audit-labs/audit-tools
cd audit-tools
pip install ".[tui]"
audit-tui            # or: python audit_tui.py
```

The TUI reads connection details from the environment if they are set
(`GITHUB_ORG`, `GITHUB_TOKEN`, `GITLAB_GROUP`, `GITLAB_TOKEN`, `AWS_PROFILE`, ...).
See [`tui/README.md`](tui/README.md) for the full list and required token scopes.

## What's included

| Directory | Description |
|---|---|
| [`applications/aws/`](applications/aws) | IAM users, account/root security, password policy, S3 public access, open security groups, CloudTrail, Config, SSO |
| [`applications/github/`](applications/github) | Admin enumeration, org security settings, webhooks, deploy keys, secret-scanning/Dependabot alerts, audit log, branch protections, commits |
| [`applications/gitlab/`](applications/gitlab) | Group/project members, branch protections, approvals, pipelines, audit events |
| [`databases/mongo/`](databases/mongo) | MongoDB admin enumeration |
| [`databases/mysql/`](databases/mysql) | MySQL admin and password queries |
| [`databases/oracle/`](databases/oracle) | Oracle admin queries |
| [`databases/postgres/`](databases/postgres) | PostgreSQL admin and password queries |
| [`databases/sql/`](databases/sql) | Generic SQL admin queries and password analysis |
| [`os/linux/`](os/linux) | Linux OS reporting, password file analysis, and SSH root login checks |
| [`project_management/`](project_management) | Audit project tracking dashboards (Alteryx, Dash, Power BI) |
| [`sampling/`](sampling) | Random, systematic, and stratified sampling tools |
| [`tui/`](tui) | Interactive terminal UI that walks you through running an audit |

Planned: [Snowflake queries](databases/snowflake) and [Windows PowerShell scripts](os/windows).

## Installation

Dependencies are optional extras, so you install only what a procedure needs. A
locked-down audit laptop never has to pull pandas, dash, or plotly if it won't
run them.

| Extra | Installs | Use for |
|---|---|---|
| `analysis` | pandas, openpyxl, xlrd, PyYAML | Sampling and data analysis |
| `aws` | boto3 | AWS collectors |
| `collectors` | requests | GitHub and GitLab collectors |
| `mongo` | pymongo | MongoDB collectors |
| `dashboards` | dash, plotly | Project dashboards |
| `tui` | textual + `aws` + `collectors` | The terminal UI |
| `all` | everything above | Full local install |
| `dev` | `all` + pytest, ruff | Development |

```bash
pip install ".[analysis]"
pip install ".[all]"
```

To install without cloning:

```bash
pip install "audit-tools[tui] @ git+https://github.com/audit-labs/audit-tools@v1.1.0"
```

`pip install -r requirements.txt` still works and installs everything.

Installing the package also puts the SQL and OS procedure library and the
sampling examples under `<prefix>/share/audit-tools/`.

## Usage

### Terminal UI

```bash
audit-tui
```

Each run writes the same package the platform's `audit.py` produces: one CSV per
check plus a `summary.txt`. GitHub, GitLab, and AWS are supported.

| Pick a platform | Choose checks | Watch it run |
|---|---|---|
| ![Platform menu](docs/screenshots/menu.png) | ![Check selection](docs/screenshots/checks.png) | ![Live run](docs/screenshots/run.png) |

### Audit sampling

```bash
audit-sample \
  --input sampling/examples/users_population.csv \
  --id-column "User ID" \
  --method random \
  --sample-size 5 \
  --seed 20260707 \
  --out ./output
```

Each run writes the selected sample, the validated population, reconciliation
files, methodology notes, a manifest, and a log for the workpapers. The same seed
selects the same rows on every install. See [`sampling/README.md`](sampling/README.md).

### Scripts and queries

```bash
./os/linux/report/linux.sh
```

Output is printed to the terminal or saved to a file, depending on the script.

## Stability

Audit Tools has been stable since **v1.0.0**. It is a curated collection of
runnable scripts and a TUI, not an importable library. Each release is tagged so
an engagement can pin an exact revision. See [`CHANGELOG.md`](CHANGELOG.md).

## Contributing

Contributions are welcome: new audit scripts, improvements, documentation, and
testing against other datasets. See [`CONTRIBUTING.md`](CONTRIBUTING.md).

To report a security issue, see [`SECURITY.md`](SECURITY.md).

## License

[GPL-3.0-or-later](LICENSE)
