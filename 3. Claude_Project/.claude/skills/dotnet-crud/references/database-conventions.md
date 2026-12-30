# Database Development Conventions

## Entity Framework Core

- Use EF Core as the ORM.
- Use asynchronous database operations.
- Use CancellationToken.
- Use AsNoTracking() for read-only operations.
- Use LINQ projections for read queries.
- Avoid unnecessary entity materialization.
- Avoid N+1 queries.
- Avoid loading entire tables into memory.

## Entity Configuration

Use IEntityTypeConfiguration<TEntity>.

Configure:

- Primary keys.
- Foreign keys.
- Relationships.
- Column types.
- Maximum string lengths.
- Required and optional properties.
- Indexes.
- Default values.

Prefer Fluent API for centralized entity configuration.

## Relationships

- Define relationships explicitly.
- Configure delete behaviors deliberately.
- Avoid unintended cascade deletes.
- Prevent circular serialization through DTOs.

## Query Optimization

- Select only required columns.
- Use pagination for collection queries.
- Apply filtering at database level.
- Avoid unnecessary Include() and ThenInclude().
- Inspect generated SQL for complex queries.
- Create indexes based on actual query patterns.

## Transactions

Use transactions when multiple database operations must succeed or fail together.

Avoid unnecessary transactions for single atomic operations.

## Database Migrations

- Use EF Core migrations.
- Give migrations meaningful names.
- Review generated migration scripts.
- Never modify production databases without approval.
- Never execute database update commands without explicit approval.
- Never drop existing production tables or databases.

## Naming Conventions

- Use PascalCase for C# entities and properties.
- Follow existing database naming conventions.
- Keep DbSet names consistent.
- Use meaningful entity and property names.

## Data Integrity

- Enforce required fields.
- Configure appropriate unique constraints.
- Validate foreign key relationships.
- Avoid silently overwriting existing records.
- Use UTC for timestamps.
- Handle concurrency where necessary.

## Performance

- Avoid synchronous database calls.
- Avoid unnecessary SaveChangesAsync() calls.
- Batch operations when appropriate.
- Use ExecuteUpdateAsync() and ExecuteDeleteAsync() where appropriate and supported.
- Avoid retrieving unnecessary records.
