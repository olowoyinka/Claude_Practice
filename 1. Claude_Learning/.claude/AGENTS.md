# AGENTS.md

## Project Overview

Employee Management System built with C# and ASP.NET Core Web API using Clean Architecture.

## Technology Stack

- .NET 10
- C#
- ASP.NET Core Web API
- Entity Framework Core
- SQL Server / PostgreSQL
- xUnit
- Moq

## Architecture

Follow Clean Architecture with these layers:

- API: HTTP endpoints and request handling.
- Application: Business use cases, interfaces, and DTOs.
- Domain: Entities and business rules.
- Infrastructure: Database persistence and external integrations.

### Dependency Rules

- Domain must not depend on other application layers.
- Application must not depend on Infrastructure or API.
- Infrastructure implements abstractions defined by inner layers.
- API acts as the application entry point.

## Coding Standards

- Follow SOLID, DRY, and KISS.
- Use meaningful names.
- Prefer small, focused methods.
- Apply constructor dependency injection.
- Avoid unnecessary abstractions.
- Avoid duplicated business logic.
- Use nullable reference types correctly.
- Prefer asynchronous I/O operations.
- Pass CancellationToken where appropriate.

## API Development

- Follow RESTful conventions.
- Keep controllers thin.
- Use DTOs for requests and responses.
- Validate incoming requests.
- Use appropriate HTTP status codes.
- Implement centralized exception handling.
- Document endpoints using OpenAPI.

## Database Development

- Use EF Core.
- Use AsNoTracking for read-only operations.
- Apply filtering and pagination in SQL.
- Avoid loading entire tables into memory.
- Avoid N+1 queries.
- Configure relationships explicitly.
- Preserve database integrity.
- Never execute destructive database commands without approval.

## Security

- Follow OWASP Top 10 and OWASP API Security Top 10.
- Enforce authentication and authorization.
- Protect tenant-specific resources.
- Never hardcode secrets.
- Use parameterized SQL.
- Avoid exposing sensitive data.

## Testing

- Use xUnit.
- Follow Arrange, Act, Assert.
- Write unit and integration tests.
- Cover success, failure, and edge cases.
- Do not remove failing tests to achieve a successful build.

## Git

- Do not overwrite unrelated changes.
- Do not commit or push without approval.
- Review changes before committing.
- Use meaningful commit messages.

## Implementation Workflow

1. Inspect the existing implementation.
2. Understand the requirements.
3. Identify affected layers.
4. Implement the smallest appropriate change.
5. Add or update tests.
6. Build affected projects.
7. Run relevant tests.
8. Report changes and verification results.

## Important

- Preserve existing business behaviour unless explicitly instructed otherwise.
- Do not invent requirements or database schema.
- Do not introduce unnecessary dependencies.
- Do not claim successful builds or tests without verification.
