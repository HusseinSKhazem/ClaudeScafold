#!/usr/bin/env python3
"""SessionStart hook: inject activeContext.md + recent git activity into context.
Keeps startup cheap: only the active context, never the full memory bank."""
import subprocess, os, sys

ACTIVE = ".claude/memory/activeContext.md"

out = []
if os.path.exists(ACTIVE):
    with open(ACTIVE) as f:
        out.append("## Active context (from memory bank)\n" + f.read().strip())

try:
    log = subprocess.run(
        ["git", "log", "--oneline", "-5"],
        capture_output=True, text=True, timeout=5
    ).stdout.strip()
    if log:
        out.append("## Last 5 commits\n" + log)
except Exception:
    pass

if out:
    print("\n\n".join(out))
sys.exit(0)
