---
description: Review the current diff like a strict senior engineer
allowed-tools: Bash(git diff:*), Bash(git status:*)
---
Run `git diff` (staged + unstaged) and review it:
- Correctness: edge cases, error paths, race conditions.
- Security: check against `.claude/rules/security.md` — especially tenant scoping and input validation.
- Consistency: does it match patterns in `.claude/memory/patterns.md`?
- Tests: is the change covered? If not, say exactly which test is missing.
Output: blocking issues first, then suggestions, then nitpicks. Be terse. No praise.
