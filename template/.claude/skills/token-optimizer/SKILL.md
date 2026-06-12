---
name: token-optimizer
description: Reduce LLM cost and latency — prompt caching, model routing, context pruning, batching, output control. Use when the task mentions token cost, API bills, rate limits, slow responses, context window pressure, or "make this cheaper".
---
# Token Optimizer Skill

## Measure first (non-negotiable)
You cannot optimize an unmeasured bill. Before changing anything, get per-request: input tokens, cached tokens, output tokens, model, latency — segmented by feature. One day of logging beats a month of guessing. See `references/measurement.md`.

## The cost equation — attack in this order (biggest lever first)
1. **Don't call the model.** Cache identical/deterministic results; precompute; use code for things code does (parsing, math, validation). The cheapest token is the one never sent.
2. **Route to a smaller model.** Classification, extraction, routing, summaries of short text → smallest model that passes your eval. Keep the big model for reasoning/generation. A router (cheap model or heuristic) deciding "easy/hard" typically cuts 40-70% of spend.
3. **Cache the prompt prefix.** Order context as [system][tools][stable knowledge][volatile user turn]; mark cache breakpoints after the stable blocks. Byte-identical prefix = ~90% input discount on hits. Timestamps and request IDs in the prefix silently kill this.
4. **Shrink the input.** Retrieval over stuffing (send 5 relevant chunks, not the corpus); strip HTML/boilerplate before the model sees it; summarize old conversation turns instead of replaying them.
5. **Cap the output.** Output tokens cost 3-5x input. Set max_tokens per task type; demand terse formats ("return JSON only", "≤3 bullets"); never ask for explanations you won't read.
6. **Batch the non-urgent.** Anything that can wait (nightly enrichment, bulk classification) goes through batch APIs at ~50% discount.

## Agentic-workflow specifics (this framework's own design)
- One hot file at session start; everything else just-in-time.
- Progressive disclosure: indexes in context, detail in files the agent reads on demand.
- Subagents return SUMMARIES, never raw transcripts. A subagent that returns 20K tokens of context defeated its purpose.
- Tool outputs bounded and truncated (see agent-creation skill) — unbounded tool output is the #1 silent context killer.
- Compaction: persist state to files BEFORE context compresses (this framework's PreCompact hook), so recovery doesn't require re-deriving.

## Red flags to hunt in any codebase
- Conversation history replayed in full every turn → summarize turns older than N.
- The same system prompt assembled with per-request data baked in → split stable/volatile, cache stable.
- "Let's send the whole file/doc for context" → retrieval or targeted reads.
- Retry loops that resend full context on transient errors → retry the request, don't rebuild it.
- max_tokens unset everywhere → set it; runaway outputs are real money.

## References (load only when needed)
- `references/measurement.md` — minimal token telemetry pattern + what to alert on
- `references/model-routing.md` — building a router that doesn't degrade quality
