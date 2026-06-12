---
description: Full feature workflow — plan, branch, implement, test, review, sync
argument-hint: [feature description]
---
Feature: $ARGUMENTS

Execute this pipeline, stopping for approval after step 1:
1. /plan $ARGUMENTS
2. Create branch `feature/<slug>`.
3. Implement in the planned commit-sized steps. After each step run the test command from CLAUDE.md.
4. /review and fix every blocking issue.
5. /sync-memory
6. Summarize: what shipped, what's deferred, suggested PR description.
