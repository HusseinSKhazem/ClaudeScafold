#!/usr/bin/env python3
"""PostToolUse hook: auto-format the file that was just edited. Non-blocking."""
import json, sys, subprocess, shutil, os

FORMATTERS = {
    ".py":  ["ruff", "format"],
    ".cs":  ["dotnet", "format", "--include"],
    ".ts":  ["npx", "prettier", "--write"],
    ".tsx": ["npx", "prettier", "--write"],
    ".js":  ["npx", "prettier", "--write"],
    ".json":["npx", "prettier", "--write"],
}

def main():
    try:
        payload = json.load(sys.stdin)
    except Exception:
        sys.exit(0)
    path = (payload.get("tool_input") or {}).get("file_path", "")
    if not path or not os.path.exists(path):
        sys.exit(0)
    ext = os.path.splitext(path)[1]
    cmd = FORMATTERS.get(ext)
    if not cmd or not shutil.which(cmd[0]):
        sys.exit(0)
    subprocess.run(cmd + [path], capture_output=True, timeout=30)
    sys.exit(0)

if __name__ == "__main__":
    main()
