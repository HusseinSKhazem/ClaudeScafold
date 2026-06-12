# Project: {{PROJECT_NAME}}

> Keep this file under 60 lines. Deep context lives in `.claude/memory/` and is loaded on demand — never inline it here.

## What this is
{{ONE_SENTENCE_DESCRIPTION}}

## Stack
- Backend: {{e.g. .NET 9 / FastAPI}}
- Frontend: {{e.g. Blazor Server / React + Vite + TS}}
- Data: {{e.g. PostgreSQL + Qdrant + Redis}}

## Commands
```bash
{{BUILD_CMD}}        # build
{{TEST_CMD}}         # run tests (ALWAYS run before claiming done)
{{LINT_CMD}}         # lint/format
{{RUN_CMD}}          # run dev server
```

## Memory protocol (IMPORTANT)
- At session start, read `.claude/memory/activeContext.md` ONLY. Read other memory files just-in-time when the task touches them.
- Architecture questions → `.claude/memory/architecture.md`
- Past decisions / "why is it like this" → `.claude/memory/decisions.md`
- Recurring bugs & fixes → `.claude/memory/patterns.md`
- Before ending a significant session, run `/sync-memory`.
- Never delete memory content. Mark stale entries `[DEPRECATED yyyy-mm-dd]` instead.

## Hard rules (always apply — incl. when creating new files)
- Never commit secrets, .env files, or API keys. Parameterized queries only.
- Never modify lint/test configs to make checks pass. Never use `--no-verify`.
- New API endpoints: validate input at the edge, typed DTOs, consistent error shape.
- New DB migrations are forward-only. New tables get created_at/updated_at + indexed FKs.
- New tests required for new behavior and every bugfix.
- Prefer editing existing files over creating new ones. Small, focused diffs.
> Path-scoped rules in `.claude/rules/` add detail when EDITING matching files, but
> don't fire when CREATING them — so the creation-critical version lives here.

## Where things live
- Domain rules per area: `.claude/rules/` (auto-scoped by path)
- Reusable workflows: `.claude/skills/` (rag-system, caching, memory-bank, code-review)
- Slash commands: `/plan`, `/review`, `/sync-memory`, `/new-feature`

## Don't
- Don't re-explain the whole codebase in responses — reference file paths.
- Don't load `.claude/memory/archive/` unless explicitly asked.
