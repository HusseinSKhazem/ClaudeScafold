# LLM-specific caching

## 1. Anthropic prompt caching (server-side)
Structure prompts as: [stable system prompt][stable tools/RAG corpus][volatile user turn].
Mark the stable prefix with cache_control breakpoints. Rules:
- Order matters — anything BEFORE the breakpoint must be byte-identical between calls.
- Don't put timestamps, request IDs, or per-user data in the cached prefix.
- Biggest win: large system prompts + tool definitions + static knowledge blocks.

## 2. Response caching (your side)
Key = hash(model + system_prompt_version + normalized_user_input).
- Only for deterministic-ish tasks: classification, extraction, translation of identical inputs.
- NEVER for conversational replies (context differs) or anything time-sensitive.
- TTL: tie to prompt version — bump version on any prompt change to invalidate.

## 3. Embedding cache
Key = hash(model_name + text). Permanent storage, this never goes stale.
Check before EVERY embed call; in batch ingestion this typically saves 60-90% of embedding cost on re-runs.

## 4. Semantic cache (use sparingly)
"Similar question → reuse answer" via embedding similarity. Threshold ≥ 0.95 cosine and only for FAQ-style bots.
Risk: confidently wrong answers to subtly different questions. Log every semantic-cache hit with both questions for audit.
