---
description: Testing conventions
globs: tests/**, **/*test*, **/*Test*, **/*spec*, **/*Spec*
---
# Testing
- Every bugfix gets a regression test reproducing the original failure first.
- Test names describe behavior: `Method_Scenario_ExpectedResult` (or `test_<behavior>` in Python).
- Arrange / Act / Assert with blank lines between sections.
- No mocking the unit under test. Mock only external boundaries (DB, HTTP, queue).
- A "done" claim requires the full test command from CLAUDE.md to pass — paste the output.
