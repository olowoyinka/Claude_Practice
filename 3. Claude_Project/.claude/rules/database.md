---
paths:
  - "src/EmployeeManagement.Infrastructure/**/*.cs"
---

# EF CORE DATABASE RULES

Use Entity Framework Core with SQL Server.

## Querying

- Use AsNoTracking for read-only operations.
- Filter records inside the database.
- Use Select projections.
- Implement pagination at the database level.
- Avoid loading entire tables.
- Avoid N+1 queries.
- Inspect generated SQL for complex queries.

## Entity Configuration

Use IEntityTypeConfiguration<TEntity>.

Configure:

- Primary keys.
- Required properties.
- Maximum lengths.
- Foreign keys.
- Indexes.
- Delete behaviours.

## Migrations

Never edit historical migrations without approval.

Never automatically apply migrations.

Always inspect generated migration code.

Never run migrations against production.
