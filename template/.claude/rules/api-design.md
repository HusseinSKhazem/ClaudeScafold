---
description: API endpoint conventions
globs: **/Controllers/**, **/api/**, **/routes/**, **/Endpoints/**, **/*Controller*
---
# API design
- REST nouns, plural: `/api/v1/appointments`, never `/getAppointments`.
- Every endpoint: input validation at the edge → typed request/response DTOs → no entities over the wire.
- Errors return RFC 7807 problem+json shape: { type, title, status, detail, traceId }.
- Pagination on every collection endpoint from day one (cursor preferred, `?limit=&cursor=`).
- Idempotency keys on any endpoint that creates payments, messages, or bookings.
