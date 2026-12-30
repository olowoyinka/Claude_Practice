---
name: database-migration
description: Creates, reviews and manages Entity Framework Core database migrations for enterprise .NET applications. Use when modifying entities, database schemas, relationships, indexes, constraints, SQL Server configurations or EF Core migrations.
---

# Database Migration Management

## Objective

Manage database schema changes safely, consistently and reliably using EF Core migrations.

## Technology Standards

- .NET 10
- Entity Framework Core 10
- SQL Server
- EF Core Fluent API
- SQL migrations

## 1. Analyze Existing Database Architecture

Before making database changes:

- Inspect the DbContext.
- Inspect entity configurations.
- Identify existing migrations.
- Review entity relationships.
- Inspect primary and foreign keys.
- Review indexes and constraints.
- Identify database triggers.
- Check existing database naming conventions.
- Determine the startup and infrastructure projects.

Never assume the database schema.

## 2. Entity Changes

When modifying entities:

- Maintain consistency with the existing database schema.
- Use correct nullable and non-nullable properties.
- Configure relationships explicitly.
- Define appropriate column types.
- Define maximum string lengths.
- Configure indexes where necessary.
- Avoid unintended schema changes.

## 3. Migration Creation

Use meaningful migration names.

Example:

dotnet ef migrations add AddEmployeeDepartment \
  --project src/EmployeeManagement.Infrastructure \
  --startup-project src/EmployeeManagement.API \
  --output-dir Persistence/Migrations

Before creating migrations:

- Confirm the correct DbContext.
- Verify entity configurations.
- Check the migration history.
- Ensure the intended projects are selected.

## 4. Migration Review

Review generated migrations for:

- Unexpected table creation.
- Unintended column deletion.
- Incorrect nullability changes.
- Incorrect default values.
- Missing indexes.
- Incorrect foreign keys.
- Unintended cascade deletes.
- Destructive data operations.
- Unnecessary schema modifications.

Never accept destructive migrations without explicit review and approval.

## 5. SQL Script Generation

Generate SQL scripts for review before database deployment.

Example:

dotnet ef migrations script \
  --project src/EmployeeManagement.Infrastructure \
  --startup-project src/EmployeeManagement.API

For production, prefer reviewed and version-controlled deployment scripts.

## 6. Database Safety

Classify database changes:

### Non-destructive

- Adding nullable columns.
- Adding tables.
- Adding non-breaking indexes.
- Adding compatible relationships.

### Potentially destructive

- Dropping columns.
- Dropping tables.
- Renaming columns.
- Changing column types.
- Making nullable columns required.
- Changing primary keys.
- Changing delete behaviors.
- Deleting or transforming existing data.

Potentially destructive changes require explicit approval and a rollback or recovery strategy.

## 7. Database Update Rules

Never automatically execute:

- dotnet ef database update
- Database drop commands.
- Production SQL scripts.
- Destructive SQL statements.

Require explicit approval before applying migrations.

Do not assume that a rollback migration restores deleted data.

## 8. Database Performance

Review:

- Indexing strategy.
- Query execution plans where available.
- Foreign key indexes.
- Unique constraints.
- Large table modifications.
- Locking implications.
- Migration execution time.

Avoid introducing unnecessary indexes.

## 9. Database Integrity

Ensure:

- Referential integrity.
- Correct foreign key constraints.
- Appropriate unique constraints.
- Valid default values.
- Correct nullable configurations.
- Deliberate delete behaviors.

## 10. Migration Testing

Where possible:

- Test migrations against a disposable database.
- Verify upgrade paths.
- Verify rollback feasibility.
- Check generated SQL.
- Confirm application compatibility.
- Verify existing records remain valid.

## Related Skills

- dotnet-crud for entity and persistence implementation.
- code-review for migration review.
- performance-review for query optimization.
- debug-api for database-related API failures.

## Restrictions

- Never modify production databases without approval.
- Never drop production data.
- Never delete migrations that have already been applied without a migration recovery plan.
- Never expose database credentials.
- Never execute unreviewed destructive SQL.
- Never assume migration rollback is data-safe.

## Completion Report

Provide:

- Migration name.
- Schema changes.
- Affected tables.
- SQL review summary.
- Potentially destructive operations.
- Testing performed.
- Deployment instructions.
- Rollback or recovery strategy.
