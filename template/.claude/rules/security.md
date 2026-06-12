---
description: Security rules — applies everywhere
---
# Security
- All user input is hostile. Validate at every trust boundary, not just the UI.
- Parameterized queries ONLY. Any string-built SQL is an automatic rejection.
- Secrets come from env/secret manager — never literals, never logged, never in test fixtures.
- Multi-tenant code: every data access must be scoped to the current tenant. Flag any query without a tenant filter.
- New dependencies: justify need, check maintenance status, prefer stdlib.
