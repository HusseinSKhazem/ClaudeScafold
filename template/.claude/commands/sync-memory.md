---
description: Persist session knowledge into the memory bank (run before ending a session)
---
Update the memory bank from this session. Be surgical — append, don't rewrite:
1. `.claude/memory/progress.md` — add a dated entry: done / learned / files touched.
2. `.claude/memory/activeContext.md` — rewrite to reflect CURRENT state only (≤ 40 lines). Move finished items out.
3. `.claude/memory/decisions.md` — append an ADR entry for any decision made this session (skip if none).
4. `.claude/memory/patterns.md` — append any bug→cause→fix discovered (skip if none).
Never delete prior content in decisions/patterns/progress; mark stale items `[DEPRECATED yyyy-mm-dd]`.
Show me the diff of what you changed.
