---
description: Database & migration conventions
globs: **/migrations/**, **/Persistence/**, **/*.sql, **/Migrations/**
---
# Database
- Migrations are forward-only. Never edit an applied migration — write a new one.
- Every table: created_at, updated_at. Soft-delete (deleted_at) for user-facing entities.
- Index every FK and every column used in WHERE on hot paths. Note the reason in the migration.
- No N+1: any loop over entities making queries gets flagged; use joins/includes/batch loads.
