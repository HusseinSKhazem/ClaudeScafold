## Stack
- Frontend: React 19 + Vite + TypeScript
- Styling: {{Tailwind / CSS Modules}}
- State: server state via TanStack Query; minimal client state
- Tests: Vitest + Testing Library

## Commands
```bash
pnpm install
pnpm test
pnpm lint && pnpm typecheck
pnpm dev
```

## Conventions
- Components: function components only; one component per file; colocate tests.
- Data fetching only in hooks (`useXxxQuery`), never inside components inline.
- Accessibility is not optional: interactive elements are buttons/links, labeled inputs.
