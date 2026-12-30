---
name: dotnet-crud
description: Generates complete enterprise-grade CRUD functionality in .NET 10 applications using Clean Architecture, ASP.NET Core Web API, EF Core and SQL Server. Use when creating entities, DTOs, repositories, services, validators, controllers or CRUD endpoints.
---

# .NET CRUD Development

## Objective

Generate complete, maintainable and production-ready CRUD functionality while following the existing solution architecture and engineering conventions.

## Technology Standards

- .NET 10
- C#
- ASP.NET Core Web API
- Entity Framework Core
- SQL Server
- Clean Architecture
- Dependency Injection
- LINQ
- Async/Await

## Implementation Workflow

### 1. Analyze Existing Architecture

Before generating code:

- Inspect the solution structure.
- Identify the relevant projects and namespaces.
- Examine existing entities and relationships.
- Inspect DbContext configurations.
- Review existing repositories and services.
- Identify established DTO and API response patterns.
- Check dependency injection registrations.
- Review existing validation and exception-handling mechanisms.

Never assume the project structure.

### 2. Domain Layer

Create or modify:

- Domain entities.
- Domain interfaces where required.
- Enumerations.
- Value objects where appropriate.

Requirements:

- Follow existing naming conventions.
- Define appropriate primary keys.
- Configure nullable properties correctly.
- Keep infrastructure dependencies outside Domain.
- Avoid unnecessary data annotations.

### 3. Application Layer

Implement:

- Create DTOs.
- Update DTOs.
- Response DTOs.
- Service interfaces.
- Application services.
- Validators.
- Mapping configurations where required.

Requirements:

- Keep business logic in the Application layer.
- Never expose EF Core entities directly.
- Validate incoming data.
- Use CancellationToken.
- Avoid unnecessary abstractions.

### 4. Infrastructure Layer

Read `references/database-conventions.md` when:

Implement:

- Repository interfaces or implementations according to existing architecture.
- EF Core entity configurations.
- Database queries.
- DbContext registrations.

Requirements:

- Use asynchronous database operations.
- Use AsNoTracking() for read-only queries.
- Use LINQ projections.
- Avoid N+1 queries.
- Avoid unnecessary Include() and ThenInclude().
- Do not load entire tables unnecessarily.

### 5. API Layer

Read `references/api-conventions.md` when:

Implement RESTful endpoints:

- POST: Create.
- GET: Retrieve collections.
- GET by ID: Retrieve one.
- PUT: Update.
- DELETE: Delete.

Requirements:

- Keep controllers thin.
- Delegate business logic to services.
- Apply authentication and authorization.
- Use appropriate HTTP status codes.
- Follow existing response conventions.

### 6. Validation and Error Handling

Handle:

- Invalid requests.
- Missing records.
- Duplicate records.
- Invalid relationships.
- Database constraint violations.
- Unexpected exceptions.

Use centralized exception handling.

Never expose stack traces or internal database details.

### 7. Dependency Injection

Register all required services, repositories, validators and configurations.

Follow the existing dependency injection strategy.

### 8. Testing

Create or update tests covering:

- Successful creation.
- Invalid input.
- Duplicate records.
- Missing records.
- Successful updates.
- Successful deletion.
- Authorization.
- Database-related edge cases.

### 9. Verification

Run:

1. dotnet restore.
2. dotnet build.
3. Relevant unit tests.
4. Relevant integration tests.

Do not claim verification succeeded unless the commands were executed successfully.

## Related Skills

Consult:

- api-design for endpoint and API contract design.
- database-migration for database schema changes.
- code-review for implementation review.
- performance-review for query and application optimization.

## Restrictions

- Do not introduce unnecessary NuGet packages.
- Do not expose database entities through API responses.
- Do not bypass authentication or authorization.
- Do not modify production configurations.
- Do not execute database migrations without approval.
- Do not introduce breaking API changes without approval.

## Completion Report

Summarize:

- Files created or modified.
- Features implemented.
- API endpoints introduced.
- Database changes required.
- Tests executed.
- Build verification results.
- Outstanding issues.
