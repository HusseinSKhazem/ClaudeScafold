---
name: code-review
description: Systematic review checklist for diffs and PRs. Use when reviewing code, before commits, or when the user asks "is this good / check this".
---
# Code Review Skill

## Order of inspection (stop at first BLOCKING)
1. **Security**: injection, secrets, missing tenant scoping, authz on new endpoints.
2. **Correctness**: error paths, null/empty/boundary inputs, concurrency on shared state.
3. **Data**: migrations forward-only? indexes for new query patterns? N+1 introduced?
4. **Tests**: does a failing test exist for the bug being fixed? new behavior covered?
5. **Consistency**: matches `.claude/memory/patterns.md` and the rule files for touched paths.
6. **Size**: > 400 changed lines → request a split before reviewing further.

## Severity definitions
- BLOCKING: security, data loss, correctness, missing tests for changed behavior.
- WARN: perf risks, unclear naming, convention drift.
- NIT: style; auto-fixable things don't get comments, they get a formatter.

## Output contract
Terse findings list grouped by severity, each with file:line and a one-line fix. No praise, no summaries of what the code does.
