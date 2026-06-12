---
name: caching
description: Add or fix caching — Redis, in-memory, HTTP, or LLM response caching. Use when the task mentions performance, slow endpoints, repeated expensive calls, rate limits, or token cost reduction.
---
# Caching Skill

## Before adding ANY cache, answer in writing:
1. What is the measured cost of a miss? (If you haven't measured, measure first.)
2. What is the staleness tolerance? → this IS your TTL, don't invent one.
3. What invalidates it? If the answer is "nothing clean", use short TTL instead of invalidation logic.

## Layer selection
| Need | Use |
|---|---|
| Single process, < ~100MB, OK to lose on restart | In-memory (IMemoryCache / functools.lru_cache / Map) |
| Shared across instances / survives restart | Redis |
| Public GET responses | HTTP: Cache-Control + ETag (let CDN/browser do the work) |
| Identical LLM prompts (system prompt, RAG context) | Anthropic prompt caching — cache_control on stable prefix blocks |
| Embeddings | Content-hash keyed, permanent (Redis or DB column) |

## Key design (strict)
`{app}:{entity}:{version}:{id}` e.g. `myapp:user-prefs:v2:u_413`
- Version segment lets you invalidate a whole class by bumping, no SCAN/KEYS ever.
- Include tenant_id in the key for any tenant-scoped data — cross-tenant cache leaks are security bugs, not perf bugs.

## Patterns
- **Cache-aside** (default): read → miss → load → set with TTL. Add ±10% TTL jitter to prevent stampedes.
- **Stampede protection** on hot keys: lock-per-key or "serve stale while revalidating".
- **Negative caching**: cache "not found" for a SHORT ttl (30-60s) to absorb retry storms.

## Non-negotiables
- Every cache read path must work correctly when Redis is DOWN (degrade to source, log, don't crash).
- Emit hit/miss metrics from day one; a cache without a hit-rate number is a liability.
- See `references/llm-caching.md` before caching anything LLM-related.
