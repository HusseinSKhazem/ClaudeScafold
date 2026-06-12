# Model routing without quality loss

## The pattern
classify difficulty (cheap) → route: easy → small model, hard → large model → verify (cheap check where possible).

## Building the router
1. Collect 100+ real requests, label each with the SMALLEST model that handled it acceptably (run them through each tier once).
2. Start with heuristics: input length, task type, presence of code, user tier. Heuristics are free and often hit 80%.
3. Upgrade to a small-model classifier only if heuristics plateau. The router must cost <5% of what it saves.

## Safety rails
- Escalation path: if the small model's output fails validation (schema, length, confidence phrase), retry once on the big model. Log every escalation — a rising escalation rate means the router is misrouting.
- Never route by cost alone for: legal/medical/financial content, anything user-facing where tone matters, multi-step reasoning.
- Re-run the routing eval whenever a model version changes; routing tables rot.

## Typical safe wins (verify with YOUR eval, not vibes)
intent classification, language detection, field extraction from structured-ish text, dedup/similarity judgments, title/summary of short inputs, yes/no validations.

## Typical false economies
long-document synthesis (small models drop facts silently), nuanced rewriting, anything where errors are expensive to detect — the review cost eats the savings.
