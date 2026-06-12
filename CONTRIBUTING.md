# Contributing

## Principles every contribution must respect
1. **Token cost is a feature.** New files must justify their context weight. Skills: SKILL.md stays a short index; detail goes in `references/`.
2. **Generic by default.** Templates use `{{PLACEHOLDERS}}`; stack-specific content goes in `presets/`.
3. **Hooks must fail safe.** Any hook error other than an intentional block must `exit 0` — never break a user's session.
4. **No deletion semantics in memory.** Anything touching `memory/` follows append-only + `[DEPRECATED]` rules.

## Adding a skill
```
template/.claude/skills/<name>/
├── SKILL.md            # ≤ 60 lines: frontmatter (name, description w/ trigger phrases), decision tree, non-negotiables
└── references/         # the heavy stuff, loaded on demand
```
The `description` frontmatter decides auto-invocation — write it as "Use when …" with concrete trigger phrases.

## Adding a preset
One file in `presets/`: `## Stack`, `## Commands` (with the test command marked ALWAYS-run), `## Conventions` (≤ 6 bullets).

## PR checklist
- [ ] `bash -n install.sh` passes; `python3 -m py_compile` passes on any hook scripts
- [ ] settings.json still valid JSON
- [ ] README structure tree updated if layout changed
- [ ] No personal/product-specific references in template/
