#!/usr/bin/env python3
"""PreToolUse hook: block edits to protected files. Exit 2 = block, stderr fed back to Claude."""
import json, sys, fnmatch

PROTECTED = [
    ".env", ".env.*", "**/secrets/**",
    "**/*.lock", "package-lock.json", "yarn.lock",
    ".claude/memory/archive/**",   # archives are immutable
    "**/migrations/*.sql",         # never rewrite applied migrations
]

def main():
    try:
        payload = json.load(sys.stdin)
    except Exception:
        sys.exit(0)
    path = (payload.get("tool_input") or {}).get("file_path", "")
    if not path:
        sys.exit(0)
    for pat in PROTECTED:
        if fnmatch.fnmatch(path, pat) or fnmatch.fnmatch(path, f"*/{pat}"):
            print(f"BLOCKED: '{path}' matches protected pattern '{pat}'. "
                  f"Create a new file or ask the user instead.", file=sys.stderr)
            sys.exit(2)
    sys.exit(0)

if __name__ == "__main__":
    main()
