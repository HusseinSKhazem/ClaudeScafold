# Design rationale

## Why one hot file
Claude Code loads ancestor CLAUDE.md files at startup and subdirectory context lazily. Every byte
in the startup path is paid on EVERY request in the session. So the startup path is minimal by
design: a <60-line CLAUDE.md that mostly contains *pointers*, plus activeContext.md (≤40 lines)
injected by the SessionStart hook. Architecture, decisions, and patterns are read just-in-time
when their trigger fires — described in the memory protocol section of CLAUDE.md.

## Why file-based memory (no vector DB)
Claude Code's own memory model is file-based: inspectable, diffable, version-controlled, and
reviewable in PRs. A memory your team can't read in a code review is a liability. RAG belongs in
your *product* (see the rag-system skill), not in your dev-loop memory.

## Why append-only
Rewriting memory files forces re-reading them to "update" them — the most expensive possible
write pattern. Appending costs only the new entry. Deprecation markers keep history queryable:
"why did we abandon X" is answerable years later.

## Why hooks, not instructions
CLAUDE.md is delivered as user-level context: compliance is probabilistic. Hooks run as code:
compliance is deterministic. Anything that MUST hold (protected files, immutable archives,
formatting) is enforced by a hook; instructions are reserved for judgment calls.

## Why skills are split (SKILL.md + references/)
Skill descriptions are scanned for auto-invocation; bodies load when invoked; references load
only when the body points at them and the task needs them. Three-stage disclosure means the
chunking guide costs nothing until you're actually chunking.

## The compaction problem
Long sessions get compacted, and in-flight reasoning is the first casualty. The PreCompact hook
fires before compression and instructs Claude to flush unsaved decisions/state to
activeContext.md — making memory durable across compactions, not just across sessions.
