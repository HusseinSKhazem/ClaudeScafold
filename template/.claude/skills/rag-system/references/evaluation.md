# Minimal RAG eval harness

## Golden set
`eval/golden.jsonl` — one per line:
{"q": "...", "expected_sources": ["doc_12"], "expected_substring": "..."}
15-20 items covering: easy lookups, multi-doc, out-of-corpus (must answer "don't know"), tenant-isolation probes (tenant A asking about tenant B data must return nothing).

## Metrics (compute per run, store with git SHA)
- Retrieval hit@k: expected_source in top-k chunk sources
- Answer contains expected_substring (cheap proxy; upgrade to LLM-judge later)
- Isolation violations: MUST be 0 — fail the build otherwise

## When scores drop
1. Check retrieval first (hit@k) — 80% of RAG bugs are retrieval, not generation.
2. Inspect the actual retrieved chunks for 3 failing queries before touching prompts.
3. Only then tune: chunk size → top_k → rerank → prompt, in that order.
