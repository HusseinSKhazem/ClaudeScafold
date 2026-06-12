---
description: Produce an implementation plan before writing any code
argument-hint: [feature or task description]
---
Task: $ARGUMENTS

Do NOT write code yet. Produce a plan:
1. Read `.claude/memory/architecture.md` and any rules that apply to the affected paths.
2. List the files you will touch and why (table: file → change → risk).
3. Identify the riskiest assumption and how to verify it first.
4. Break the work into commits of ≤ ~150 changed lines each.
5. State the test strategy (what proves it works).
Wait for my approval before implementing.
