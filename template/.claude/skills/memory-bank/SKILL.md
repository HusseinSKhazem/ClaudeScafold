---
name: memory-bank
description: Maintain the project's file-based memory in .claude/memory/. Use when updating context, recording decisions, logging patterns, or when the user says "remember this", "save context", or "what did we decide".
---
# Memory Bank Skill

## File map & read triggers
| File | Read when | Write rule |
|---|---|---|
| activeContext.md | EVERY session start (only this one) | Rewrite freely; ≤ 40 lines; current state only |
| architecture.md | Task touches system design | Edit in place; keep table format |
| decisions.md | "Why is it like this?" / before proposing a design change | APPEND only; ADR format; deprecate, never delete |
| patterns.md | Debugging, or before fixing a "familiar" bug | APPEND only; symptom→cause→fix |
| progress.md | Writing session summary | APPEND dated entry, newest first |
| archive/ | Only when explicitly asked about old work | NEVER (immutable, hook-enforced) |

## Token discipline
- Just-in-time: read a memory file only when its trigger fires. Never bulk-load the whole directory.
- activeContext.md is the hot path — aggressively prune it; finished work moves to progress.md.
- When any file exceeds ~150 lines, move the oldest third to `archive/<file>-<yyyy-mm>.md` and leave a one-line pointer.

## Deprecation, not deletion
Stale entry → prefix with `[DEPRECATED yyyy-mm-dd: superseded by ADR-XXX]`. History is data.

## Quality bar for entries
Bad:  "Fixed the caching bug."
Good: "Redis keys missing tenant segment caused cross-tenant config leak; fixed key schema to myapp:tenant-config:v2:{tid} (see cache_keys.py:14)."
