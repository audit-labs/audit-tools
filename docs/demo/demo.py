"""Run the TUI against stubbed GitHub collectors, for recording demo.gif.

No network calls are made. Each check sleeps briefly and returns fake rows.
Output is written to ./output (gitignored).
"""

import dataclasses
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.dirname(__file__))))

from applications.github.collectors import members
from tui import github_runner
from tui.app import main

ROWS = {
    "member_roster": 48,
    "outside_collaborators": 3,
    "privileged_access": 7,
    "pending_invitations": 1,
    "team_permissions": 12,
    "permission_matrix": 96,
    "branch_protections": 8,
    "commits": 200,
}


def _fake(n):
    def collect(*_args):
        time.sleep(0.7)
        return [{"id": i} for i in range(n)]

    return collect


def _fake_collaborators(_org, _cfg):
    time.sleep(0.7)
    return []


github_runner.CHECKS[:] = [
    dataclasses.replace(c, fn=_fake(ROWS.get(c.key, 2))) for c in github_runner.CHECKS
]
members.fetch_repo_collaborators = _fake_collaborators

if __name__ == "__main__":
    main()
