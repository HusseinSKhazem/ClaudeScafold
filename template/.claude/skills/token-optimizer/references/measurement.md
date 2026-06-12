# Token telemetry (minimal viable)

## Log per request (one line, structured)
{ ts, feature, model, input_tokens, cached_tokens, output_tokens, latency_ms, ok }
The `feature` tag is the whole point — "the API costs $X" is useless; "summarization is 61% of spend" is a roadmap.

## Derived metrics (daily)
- Cost per feature = Σ(input×rate_in + cached×rate_cached + output×rate_out)
- Cache hit ratio = cached / (cached + input) — below 50% on a high-traffic feature means your prefix isn't stable; diff two requests byte-by-byte to find the contamination.
- Output ratio = output / input per feature — a rising ratio means prompts are inviting rambling.

## Alerts worth having
- Daily spend > 1.5× trailing-7-day average (catches deploys that broke caching)
- Any single request > N tokens input (catches "someone stuffed a file in")
- Cache hit ratio drop > 20% day-over-day

## The weekly ritual
Top 3 features by cost → for each, ask: smaller model? cacheable? shorter output? batchable?
One change per week, measure the delta. This is the data-pipeline loop from the agent-creation skill applied to your own bill.
