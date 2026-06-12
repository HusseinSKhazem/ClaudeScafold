# Tool design for agents

## Contracts, not wrappers
A tool is a contract: name, description (when to use, when NOT to), typed params, typed result, typed errors.
Don't expose a raw API — expose the 3-5 operations the agent's CHECK actually requires.

## Rules that prevent 90% of tool misuse
1. **Descriptions decide behavior.** Write them as: "Use when X. Do NOT use for Y (use Z instead)." Vague descriptions = roulette.
2. **Errors must be actionable.** Return "file not found: /app/cfg.yml — list the directory first" not "Error 404". The agent reads errors as instructions.
3. **Idempotent by default.** Same call twice = same result. Agents retry; non-idempotent tools turn retries into damage.
4. **Destructive ops get a dry_run param** and the loop's harness (not the LLM) decides when dry_run=false is allowed.
5. **One tool, one job.** A `manage_files(action=...)` mega-tool produces worse calls than read_file/write_file/list_dir. Splitting beats flags.
6. **Bound every output.** Tools that can return 200KB of text will. Truncate with "...[truncated, N more lines — narrow your query]".

## Result shape
{ ok: bool, data: ..., evidence: "what proves this worked", hint: "next step if !ok" }
The evidence field feeds the verification loop; the hint field cuts wasted iterations.

## Permissioning
Allowlist tools per agent role (this framework's settings.json pattern). The reviewer agent gets Read/Grep only.
Capability the agent doesn't need is capability you'll regret.
