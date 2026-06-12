# How Claude Scaffold works

A plain-language walkthrough of what this is, how it behaves in a real project, and — honestly — when it helps and when it doesn't.

---

## The problem it solves

Every new Claude Code session starts from zero. The architecture you settled on yesterday, the bug you fought last week, the reason you chose Postgres over Mongo — gone. So you re-explain your project at the start of every session, burning time and tokens to rebuild context the agent had an hour ago.

Most fixes for this make it worse: they stuff a giant `CLAUDE.md` or a full "memory" dump into context, which you then pay for on *every single request* for the rest of the session.

Claude Scaffold takes the opposite approach: **remember everything, load almost nothing.**

---

## The core idea in one sentence

A file-based memory bank with exactly **one hot file** loaded at startup, plus rules and skills that load only when the task actually touches them — so the agent keeps full project memory while the per-request context stays small.

---

## What gets installed

A single `.claude/` directory and a lean `CLAUDE.md` at your project root:

```
your-project/
├── CLAUDE.md                  Lean master file (<60 lines), loaded every session
└── .claude/
    ├── settings.json          Permissions + lifecycle hooks
    ├── memory/                File-based memory bank (committed to git)
    │   ├── activeContext.md   ← the ONLY file loaded at session start
    │   ├── architecture.md    System shape, boundaries, constraints
    │   ├── decisions.md       Append-only decision log (ADRs)
    │   ├── patterns.md        Bug → root cause → fix knowledge base
    │   ├── progress.md        Dated session log
    │   └── archive/           Immutable cold storage
    ├── rules/                 Standards, path-scoped where useful
    ├── skills/                Reusable expertise (agent-creation, token-optimizer,
    │                          rag-system, caching, memory-bank, code-review)
    ├── commands/              /plan  /review  /sync-memory  /new-feature  /onboard
    ├── agents/                code-reviewer · architect · doc-writer
    └── hooks/scripts/         Guard files · auto-format · inject context · pre-compact save
```

Everything is plain markdown and Python. No database, no service, no dependency to install. You can read, diff, and review all of it in a pull request.

---

## How you use it: two flows

### 1. Setup — once per project

```mermaid
flowchart LR
    A[Run install.sh] --> B[Run /onboard once]
    B --> C[Project ready]
```

`install.sh` copies the `.claude/` directory and `CLAUDE.md` in (it never overwrites an existing memory bank). Then you run `/onboard` once inside Claude Code: it scans your repo, fills in the stack and commands in `CLAUDE.md`, and seeds the memory bank from what it finds. That's the only required setup step.

### 2. The daily loop — every working session

```mermaid
flowchart TD
    A[Session start<br/>reads memory bank] --> B[/new-feature<br/>plan, then you approve/]
    B --> C[Build the feature<br/>rules + skills load on demand]
    C --> D[/review<br/>catch bugs and scope creep/]
    D --> E[/sync-memory<br/>writes memory bank/]
    E -. carries over to next session .-> A
```

The dashed arrow is the whole point: what `/sync-memory` writes at the end of a session is what the agent reads at the start of the *next* one. The loop closes, and you stop re-explaining your project.

Everything else in the framework exists to make the inside of that loop better — but the loop is the value.

---

## Why the per-request context stays small

This is the part most "memory" setups get wrong. Four design choices keep the token cost down:

1. **One hot file.** At session start, a hook injects only `activeContext.md` (capped at ~40 lines) plus your last few git commits. Architecture, decisions, and patterns are read *just-in-time* — architecture loads when you're designing, patterns load when you're debugging, and never otherwise.

2. **Rules load by relevance.** Testing standards load when you touch test files; API standards load when you touch endpoints. They don't sit in context during unrelated work.

3. **Skills disclose progressively.** Each skill is a short index. The heavy reference material (chunking strategies, model-routing tables) lives in `references/` and loads only when the task reaches for it.

4. **Memory is append-only.** Updating memory never requires re-reading it. Stale entries get a `[DEPRECATED]` marker instead of being rewritten — history stays queryable, and you never pay to "update" a file by reloading it.

---

## The hooks that run silently

Three small Python scripts (standard library only — nothing to install) run on Claude Code's lifecycle events:

- **Before any edit:** blocks writes to protected files (`.env`, applied migrations, the immutable archive). This is enforced as code, not as a polite request in a prompt — so it actually holds.
- **At session start:** injects the active context and recent git activity.
- **Before context compaction:** reminds the agent to flush unsaved decisions into the memory bank, so long sessions don't lose in-flight reasoning when context is compressed.

A fourth, optional hook auto-formats files after edits if a formatter (`ruff`, `prettier`, `dotnet format`) is present; if not, it quietly does nothing.

---

## The skills, briefly

- **agent-creation** — how to build reliable LLM agents: verification loops, declarative goals, stop conditions, tool contracts, and five ready-to-adapt loop patterns. Grounded in the goal-driven-execution idea (give the agent success criteria and a check, not step-by-step instructions).
- **token-optimizer** — how to cut LLM cost in your *own product*: prompt caching, model routing, context pruning, output caps, and the telemetry to know which feature is actually expensive.
- **rag-system** — building retrieval pipelines: chunking, embedding, vector search, tenant isolation, and an evaluation harness from day one.
- **caching** — Redis, in-memory, HTTP, and LLM response caching, with key design and stampede protection.
- **memory-bank** — the protocol that maintains `memory/` itself.
- **code-review** — a severity-ordered review checklist.

---

## When to use it — and when not to

**Use it for projects you return to across many sessions.** Ongoing work is where the memory payback exceeds the small per-request overhead, and where not losing decisions matters most.

**Skip it for one-off scripts and throwaway prototypes.** With no accumulated history to save you re-explaining, the always-loaded files (`CLAUDE.md` + global rules) are pure overhead. Honesty here is what makes the tool trustworthy for the cases where it genuinely helps.

Two more honest notes:

- It **requires Claude Code** for the automation (hooks, commands, subagents). The markdown memory and rules work in any agent that reads files; the automation does not.
- It **raises the floor** on agent behavior and preserves context. It does not write correct code for you, and instruction-following is probabilistic, not guaranteed.

---

## Credits

The always-on engineering guidelines adapt [Andrej Karpathy's observations on LLM coding pitfalls](https://x.com/karpathy), as codified by [multica-ai/andrej-karpathy-skills](https://github.com/multica-ai/andrej-karpathy-skills) (MIT). The fixed-budget experiment loop in the agent-creation skill follows the design of [karpathy/autoresearch](https://github.com/karpathy/autoresearch). Memory-bank conventions draw on file-based memory patterns from the Claude Code community.

MIT licensed. Contributions welcome — see [CONTRIBUTING.md](../CONTRIBUTING.md).
