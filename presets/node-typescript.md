## Stack
- Runtime: Node 22 + TypeScript (strict)
- Framework: {{Express / Fastify / Next.js}}
- Tests: Vitest
- Data: PostgreSQL (Drizzle/Prisma) / Redis

## Commands
```bash
pnpm install
pnpm test                # ALWAYS run before claiming done
pnpm lint && pnpm typecheck
pnpm dev
```

## Conventions
- `strict: true`, no `any` (use `unknown` + narrowing).
- ESM only. Named exports; default exports only for framework entry points.
- Zod schemas at every external boundary (HTTP, queue, env).
