#!/usr/bin/env python3
"""PreCompact hook: remind Claude to persist critical state before context compression."""
print(
  "CONTEXT IS ABOUT TO BE COMPACTED. Before continuing: append any unsaved "
  "decisions, in-progress task state, or discovered patterns to "
  ".claude/memory/activeContext.md so nothing is lost."
)
