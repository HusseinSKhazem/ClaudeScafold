---
description: Behavioral guardrails for LLM coding pitfalls — applies everywhere, always
---
# Engineering discipline
<!-- Adapted from Andrej Karpathy's observations on LLM coding pitfalls,
     popularized by multica-ai/andrej-karpathy-skills (MIT). Condensed for this framework. -->

## 1. Think before coding
- State your interpretation of the task in one or two lines BEFORE writing code.
- If the request is ambiguous, name the ambiguity and ask — never silently pick an interpretation.
- If you spot an inconsistency, a better approach, or a reason to push back: say it. Agreement is not a service.

## 2. Simplicity first
- Write the minimum code that solves the stated problem. No speculative abstractions, no "future-proofing", no config for things with one value.
- If your solution is 5x longer than the problem deserves, restart with a simpler design.
- Dead code, unused parameters, and "just in case" branches are bugs.

## 3. Surgical changes only
- Touch only what the task requires. Do not refactor, rename, reformat, or "improve" adjacent code as a side effect.
- Never modify or delete comments/code you don't fully understand — flag them instead.
- The ideal diff is the smallest one a reviewer can verify in one read.

## 4. Goal-driven execution (the loop)
- Convert every task into: GOAL (declarative success criteria) + CHECK (a command/test that verifies it).
- Loop: attempt → run the check → read the actual output → fix → repeat until the check passes.
- "It should work now" is banned. Show the passing check output. If you can't define a check, say so before starting.
