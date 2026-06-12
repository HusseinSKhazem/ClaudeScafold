# Architecture
<!-- Load JIT when the task touches system design. Diagram in words, not prose essays. -->

## System shape
{{e.g. Modular monolith — Blazor Server dashboard + WhatsApp webhook ingress + worker queue}}

## Modules / boundaries
| Module | Responsibility | Talks to |
|---|---|---|
| {{Api}} | {{...}} | {{Db, Queue}} |

## Data flow (happy path)
1. {{request enters at ...}}
2. {{...}}

## Key constraints
- {{e.g. shared-schema multi-tenancy: every query MUST filter by TenantId}}
- {{e.g. all external calls go through src/Infrastructure/Clients}}
