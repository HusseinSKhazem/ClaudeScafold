---
name: agent-creation
description: Design and build LLM agents — agentic loops, tool design, stop conditions, subagents, evaluation harnesses. Use when the task involves creating an agent, automating a workflow with an LLM, building a bot/assistant, or "make Claude do X autonomously".
---
# Agent Creation Skill

## The one architecture that works (Karpathy-style verification loop)
Every reliable agent is the same machine:
```
while not CHECK(state) and budget_remaining:
    action  = LLM(goal, state, tools)      # reason → pick ONE tool call
    state   = execute(action)               # run it, capture REAL output
    budget -= cost(action)
return state, verdict(CHECK)
```
The intelligence is not in the loop — it's in three design decisions: the GOAL, the CHECK, and the TOOLS.

## Design order (do not skip steps)
1. **Define the CHECK first.** A command, test, metric, or schema validation that returns pass/fail without an LLM judging it. If you can't define a check, you're building a generator, not an agent — say so.
2. **Make the goal declarative.** "Make the test suite pass" beats 20 imperative steps. The agent loops; you specify the finish line, not the route.
3. **Fix the budget.** Max iterations, max tokens, max wall-clock. A fixed budget makes runs comparable and failures cheap (Karpathy's autoresearch: same time budget per experiment → results comparable across any change).
4. **Minimize the writable surface.** The agent should modify the fewest files/resources possible — ideally one. Small surface = reviewable diffs = recoverable mistakes.
5. **Design tools last.** Tools come from what the CHECK demands, not from what the API offers. See `references/tool-design.md`.

## Stop conditions (an agent without all four is unsafe)
- SUCCESS: check passes → stop, report evidence.
- BUDGET: iterations/tokens/time exhausted → stop, report best state + what was tried.
- STUCK: same error twice OR no state change in N steps → stop, escalate with diagnosis. Never loop on identical failures.
- HARM: action would touch a protected resource → block (hook/allowlist), don't ask the LLM to behave.

## Single agent vs subagents
Default: ONE agent, one context. Split only when:
- a subtask needs an isolated context (e.g. review must not see the author's reasoning), or
- context would exceed budget and the subtask result compresses well (research → summary).
Orchestrator passes GOAL + CHECK down; subagent returns RESULT + EVIDENCE up. Never share raw context between siblings.

## Memory for agents
Same protocol as this framework: file-based, append-only, one hot file. An agent that re-derives knowledge every run is burning your budget — persist discovered facts, failed approaches, and environment quirks. See the memory-bank skill.

## Before shipping any agent
- 10-case eval set (incl. 2 impossible tasks — the agent must FAIL them gracefully, not hallucinate success).
- Log every iteration: action, tool output hash, tokens, verdict. Unlogged agents are undebuggable.
- Run the whole loop with the LLM mocked once — the harness must work without intelligence.

## References (load only when needed)
- `references/tool-design.md` — designing tool contracts agents don't misuse
- `references/loop-patterns.md` — ready-to-adapt loop templates (code-fix, research, data-pipeline, conversational)
