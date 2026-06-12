# Loop patterns (adapt, don't reinvent)

## 1. Code-fix loop (the classic)
GOAL: all tests pass. CHECK: `<test command>` exit code 0.
attempt → run tests → parse FIRST failure only → fix that one → repeat.
Budget: 8 iterations. STUCK: same assertion fails twice → stop, report diagnosis.
Surface: only files in the failing test's import graph.

## 2. Research/synthesis loop
GOAL: answer question Q with ≥3 corroborating sources. CHECK: every claim has a source id; coverage rubric satisfied.
search → fetch → extract claims+sources → gap analysis → search the GAP (not Q again) → repeat.
Budget: 10 fetches. Output: synthesis + source table. Anti-pattern: re-searching the same query with synonyms.

## 3. Data-pipeline loop (Karpathy autoresearch shape)
GOAL: improve METRIC on a fixed eval set within a fixed run budget.
mutate ONE variable → run (fixed budget) → measure → keep if improved else revert → log experiment → repeat.
The log IS the deliverable: every experiment with its delta, even failures.
Rule: one change per iteration — multi-variable changes make the measurement meaningless.

## 4. Conversational agent loop (support/booking bots)
Outer loop = conversation turns; inner loop = per-turn tool use.
GOAL per turn: either resolve the request or advance exactly one slot (date? name? confirmation?).
CHECK: structured state object validates (filled slots, no contradictions).
HARD stop conditions: user asks for human, sentiment drops, 3 failed slot-fills → escalate with a state summary. Never loop a frustrated user.

## 5. Self-improvement loop (use with extreme care)
Agent edits its own instructions/skills based on failures.
Constraint set: edits append-only, human reviews diffs, eval set must not regress, one instruction change per cycle.
Without all four constraints this loop degrades — drift is measurable within days.
