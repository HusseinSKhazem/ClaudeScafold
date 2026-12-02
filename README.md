# Claude Scaffold

**A drop-in `.claude/` architecture for every project. Persistent memory, minimal token cost, enforced quality.**

Claude Code forgets everything between sessions. Most fixes for this bloat your context window and slow every request. Claude Scaffold takes the opposite approach: a file-based memory bank with **one hot file**, path-scoped rules, and progressive-disclosure skills — so Claude remembers everything while loading almost nothing.

```bash
git clone https://github.com/HusseinSKhazem/ClaudeScafold claude-scaffold
./claude-scaffold/install.sh /path/to/your/project
cd /path/to/your/project && claude
# inside Claude Code:
/onboard        # scans your repo, fills the template, seeds the memory bank
```

Windows: `.\claude-scaffold\install.ps1 -Target C:\path\to\project`

## Why another framework?

| | Typical setups | Claude Scaffold |
|---|---|---|
| Session start cost | Loads entire memory bank / huge CLAUDE.md | 1 file ≤ 40 lines + 5 git log lines |
| Rules | All loaded, always | Lazy, path-scoped (`tests/**` rules load only on test files) |
| Skill detail | Inlined in context | `SKILL.md` index + `references/` loaded on demand |
| Context compaction | Loses in-flight decisions | `PreCompact` hook persists state first |
| Memory updates | Rewrite files (re-read everything) | Append-only + deprecation markers |
| Memory safety | Claude can delete history | Hooks block edits to archive & protected files |

## What's inside

```
.claude/
├── settings.json            Permissions + 4 lifecycle hooks
├── memory/                  File-based memory bank (git-versioned)
│   ├── activeContext.md     ← the ONLY file loaded at session start
│   ├── architecture.md      System shape, boundaries, constraints
│   ├── decisions.md         Append-only ADR log
│   ├── patterns.md          Bug → root cause → fix knowledge base
│   ├── progress.md          Dated session log
│   └── archive/             Immutable cold storage (hook-enforced)
├── rules/                   Path-scoped standards
│   ├── code-style.md  security.md  karpathy-guidelines.md   (global, always-on)
│   └── testing.md  api-design.md  database.md               (glob-scoped)
├── skills/                  Reusable expertise, progressive disclosure
│   ├── agent-creation/      Verification loops, tool contracts, stop conditions, 5 loop patterns
│   ├── token-optimizer/     Prompt caching, model routing, context pruning, telemetry
│   ├── rag-system/          Ingestion → chunking → embedding → retrieval → eval
│   ├── caching/             Redis / in-memory / HTTP / LLM prompt & response caching
│   ├── memory-bank/         The protocol that maintains memory/ itself
│   └── code-review/         Severity-ordered review checklist
├── commands/                /plan  /review  /sync-memory  /new-feature  /onboard
├── agents/                  code-reviewer · architect · doc-writer (isolated context)
└── hooks/scripts/           Protect files · auto-format · inject context · pre-compact save
```

## The daily loop

```
session start   → SessionStart hook injects active context (automatic)
new work        → /new-feature <desc>     plan → approve → build → review
ending session  → /sync-memory            decisions, patterns, progress persisted
next session    → Claude already knows where you left off
```

## How the token budget stays small

1. **One hot file.** `activeContext.md` is capped at 40 lines. Everything else is just-in-time: architecture loads when designing, patterns load when debugging.
2. **Path-scoped rules.** YAML frontmatter globs mean API rules never pollute frontend work.
3. **Progressive disclosure.** Skills are short indexes; heavy reference docs load only when the task needs them.
4. **Compaction survival.** Before Claude Code compresses context, a hook forces unsaved state into the memory bank.
5. **Append-only memory.** Updating memory never requires re-reading history. Stale entries get `[DEPRECATED]` markers — history is data, not garbage.

## Adapting to your stack

- `presets/` has ready `## Stack`/`## Commands` blocks: .NET, FastAPI, Node/TS, React.
- Delete rules and skills you don't use — unused context is noise.
- For monorepos, add `CLAUDE.md` files inside subfolders (`frontend/CLAUDE.md`); Claude Code lazy-loads them only when working there.

## Philosophy

- **Files over databases.** Memory you can read, diff, review in PRs, and roll back.
- **Lazy over eager.** Context is the scarcest resource; spend it only when it pays.
- **Append over rewrite.** Knowledge accumulates; it doesn't churn.
- **Hooks over hope.** "Please don't edit migrations" is a wish; an exit-2 hook is a guarantee.

## Contributing

PRs welcome — see [CONTRIBUTING.md](CONTRIBUTING.md). Good first contributions: new stack presets, new skills (keep the SKILL.md-index + references pattern), translations of docs.

> New here? Read **[docs/HOW-IT-WORKS.md](docs/HOW-IT-WORKS.md)** for a plain-language walkthrough with diagrams.

## Compatibility & honest limitations

**Requires Claude Code** (the CLI/desktop agent). The memory bank and skills are plain markdown and
work in any agent that reads files, but hooks, slash commands, subagents, and path-scoped rules are
Claude Code features. Cursor/Codex users get the memory bank + rules content, not the automation.

**What works out of the box, zero config:**
- The memory bank (`memory/`), all rules, all skills, all slash commands, subagents.
- The `guard_protected_files` and `pre_compact_snapshot` hooks (pure Python, stdlib only).

**What needs one-time tuning:**
- **Commands in `## Commands`** are placeholders (`{{TEST_CMD}}`). Run `/onboard` or edit `CLAUDE.md`
  once — until then, "run the tests" has nothing to run.
- **The auto-format hook** only fires if the formatter is installed (`ruff`, `prettier`, `dotnet format`).
  Missing formatter = it silently no-ops (by design — it never breaks your session).
- **`settings.json` permissions** are a sane default allow/deny list. Review them for your repo; the
  `deny` list blocks `.env` reads and force-push, but your project may need additions.

**Known Claude Code quirks this template already works around:**
- Path-scoped rules use the `globs:` frontmatter format, not the documented `paths:` format —
  the latter [silently fails](https://github.com/anthropics/claude-code/issues/17204) in several setups.
- Path-scoped rules don't load when *creating* new files (only when editing existing matches), so
  creation-critical rules are duplicated into the always-loaded `CLAUDE.md`.
- Verify what's actually loaded any time with `/context` and `/memory`.

**What it does NOT do:**
- It doesn't write your code or make your project correct — it raises the floor on agent behavior and
  preserves context. Instruction-following is probabilistic, not guaranteed.
- It doesn't auto-detect your stack until you run `/onboard`.

## Credits & prior art

- The `karpathy-guidelines` rule is adapted from [Andrej Karpathy's observations on LLM coding pitfalls](https://x.com/karpathy) as codified by [multica-ai/andrej-karpathy-skills](https://github.com/multica-ai/andrej-karpathy-skills) (MIT). We ship the four principles as an **always-on rule** and extend the goal-driven-loop idea into the full `agent-creation` skill.
- The fixed-budget experiment loop in `agent-creation` follows the design of [karpathy/autoresearch](https://github.com/karpathy/autoresearch).
- Memory-bank conventions draw on community CLAUDE.md/memory-bank patterns from the Claude Code ecosystem.

## License

MIT
