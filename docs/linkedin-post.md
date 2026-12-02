═══════════════════════════════════════════
LINKEDIN POST — ready to paste
═══════════════════════════════════════════

Tips before posting:
• The first 2 lines are the hook — everything after "...see more" is hidden until someone clicks. Don't waste them.
• LinkedIn strips markdown. The line breaks below are intentional; keep them.
• Post the repo link as the FIRST comment, not in the body (LinkedIn suppresses reach on posts with external links). Or put it in the body if you don't mind slightly lower reach — your call.
• Best posting window for a technical audience: Tue–Thu, mid-morning your time.
• 3–5 hashtags max, at the very end.

───────────────────────────────────────────
VERSION A — the problem-first hook (recommended)
───────────────────────────────────────────

Every Claude Code session starts by forgetting everything you taught it yesterday.

The architecture you settled on. The bug you fought last week. Why you chose Postgres over Mongo. Gone — so you re-explain your whole project at the start of every session.

I got tired of paying for that, so I built a fix and open-sourced it.

It's a drop-in .claude/ setup that gives any project a file-based memory bank. The trick isn't "remember more" — most setups do that and bloat your context so badly you pay for it on every request. The trick is: remember everything, load almost nothing.

One file loads at session start. Architecture loads only when you're designing. Bug-fix patterns load only when you're debugging. Rules load only for the files they apply to. Memory is append-only, so updating it never means re-reading it.

It also ships skills I actually use:
→ building reliable LLM agents (verification loops, stop conditions, tool design)
→ cutting LLM cost in your own product (prompt caching, model routing, output caps)
→ RAG pipelines and caching done properly

And it's honest about its limits — there's a "when NOT to use this" section in the README, because telling people to skip it for throwaway scripts is what makes it trustworthy for the work where it genuinely pays off.

Free, MIT licensed, works in any project.

Built on the shoulders of the Claude Code community and Andrej Karpathy's notes on where LLMs go wrong when coding.

Repo in the comments. Would love your feedback — especially if you break it.

#ClaudeCode #AIEngineering #DeveloperTools #LLM #OpenSource

───────────────────────────────────────────
VERSION B — the builder/credibility hook (shorter)
───────────────────────────────────────────

I open-sourced the .claude/ setup I drop into every project.

It fixes the one thing that quietly wastes the most time with AI coding agents: they forget your project between sessions, so you keep re-explaining it.

This gives any repo a file-based memory bank — committed to git, readable in a PR, no database. The design rule is "remember everything, load almost nothing": one file at startup, everything else loaded only when the task touches it. So the agent keeps full context while your per-request token cost stays small.

Plus skills for building agents, cutting LLM cost, RAG, and caching — the patterns I reach for on real work, not toy examples.

MIT licensed. Honest about when not to use it. Link in the comments.

What would you add to it?

#ClaudeCode #AIEngineering #DeveloperTools #OpenSource

═══════════════════════════════════════════
FIRST COMMENT (paste this as a reply to your own post)
═══════════════════════════════════════════

Repo: https://github.com/HusseinSKhazem/ClaudeScafold

The README has the full architecture, a "how it works" walkthrough with diagrams, and stack presets for .NET, FastAPI, Node/TS, and React. Run install.sh, then /onboard once, and you're set.
