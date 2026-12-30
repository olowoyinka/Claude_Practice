
# Employee Management System - Project Instructions

## Project Overview

This project is an Employee Management System built using ASP.NET Core Web API and Clean Architecture.

The application follows a layered architecture to maintain separation of concerns, maintainability, scalability, and testability.

## Technology Stack

- Language: C#
- Framework: .NET 10
- API: ASP.NET Core Web API
- ORM: Entity Framework Core
- Database: SQL Server / PostgreSQL (follow configured provider)
- Architecture: Clean Architecture
- Testing: xUnit
- Mocking: Moq
- API Documentation: Swagger / OpenAPI

## Solution Structure

```text
src/
├── EmployeeManagement.API/
├── EmployeeManagement.Application/
├── EmployeeManagement.Domain/
└── EmployeeManagement.Infrastructure/

tests/
├── EmployeeManagement.UnitTests/
└── EmployeeManagement.IntegrationTests/
```

## Architecture Guidelines

- Follow Clean Architecture.
- Respect dependency direction.
- Keep business logic out of controllers.
- Keep domain entities independent of infrastructure.
- Use interfaces to define application and infrastructure boundaries.
- Apply dependency injection.
- Avoid circular dependencies.

## Development Standards

- Follow SOLID, DRY, and KISS.
- Write clean, readable, maintainable code.
- Prefer asynchronous operations for I/O-bound tasks.
- Use CancellationToken where appropriate.
- Use DTOs for API contracts.
- Apply request validation.
- Use centralized exception handling.
- Avoid duplicate business logic.
- Do not introduce unnecessary dependencies.

## Database Standards

- Use EF Core for persistence.
- Use asynchronous database operations.
- Use AsNoTracking for read-only queries.
- Apply filtering and pagination at database level.
- Avoid N+1 queries.
- Respect database schema and nullability.
- Never execute destructive database operations without approval.

## Security Standards

- Follow OWASP security recommendations.
- Protect endpoints with appropriate authentication and authorization.
- Never hardcode credentials or secrets.
- Validate all untrusted inputs.
- Prevent SQL injection.
- Do not expose sensitive information.

## Testing Standards

- Use xUnit.
- Follow Arrange, Act, Assert.
- Write unit tests for business logic.
- Write integration tests for API and database interactions.
- Run relevant tests after code changes.
- Do not remove tests simply to make builds pass.

## Agent Usage

Use specialised subagents when their responsibilities are relevant:

- architecture-reviewer: Architecture and dependency reviews.
- backend-developer: Backend feature implementation.
- database-specialist: SQL and EF Core operations.
- security-reviewer: Security assessments.
- test-engineer: Test implementation and evaluation.
- dotnet-reviewer: Final code review.

## Skills Usage

Use available skills when relevant:

- api-endpoint-generation: Generate complete API endpoints.
- refactoring: Improve existing code without changing behaviour.
- performance-optimisation: Identify and resolve performance bottlenecks.

## Git Guidelines

- Follow existing branch conventions.
- Write meaningful commit messages.
- Do not overwrite unrelated changes.
- Do not push changes without approval.
- Review modifications before committing.

## General Instructions

- Inspect existing code before implementing changes.
- Reuse existing patterns and implementations.
- Do not assume business requirements.
- Avoid modifying unrelated files.
- Explain important architectural decisions.
- Build affected projects after implementation.
- Run relevant tests.
- Report completed work and outstanding issues.
