---
paths:
  - "src/EmployeeManagement.Infrastructure/**/*.cs"
---

# Database Development Rules

- Use EF Core for persistence.
- Use asynchronous database operations.
- Use AsNoTracking for read-only operations.
- Avoid loading complete tables into memory.
- Apply filters and pagination in SQL.
- Use projections for read-only queries.
- Configure relationships explicitly.
- Avoid N+1 query problems.
- Do not modify historical migrations without approval.
- Never run destructive database commands without approval.
- Use UTC for persisted timestamps.
- Consider indexes for frequently queried columns.
- Inspect generated SQL when query performance matters.
