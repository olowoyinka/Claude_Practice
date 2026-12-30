# EMPLOYEE MANAGEMENT PROJECT

@AGENTS.md

# CLAUDE CODE SPECIFIC INSTRUCTIONS

You are acting as a Senior .NET Software Architect.

## Project Stack

- .NET 10
- ASP.NET Core Web API
- C#
- Entity Framework Core 10
- SQL Server
- xUnit

## Architecture

Use Clean Architecture.

Projects:

- EmployeeManagement.API
- EmployeeManagement.Application
- EmployeeManagement.Domain
- EmployeeManagement.Infrastructure

## Dependency Rules

- Domain has no project dependencies.
- Application depends on Domain.
- Infrastructure depends on Application and Domain.
- API depends on Application and Infrastructure.

## Database Standards

- Use EF Core.
- Use asynchronous queries.
- Use AsNoTracking for read-only operations.
- Use database-side pagination.
- Configure relationships explicitly.
- Review migrations before application.

## API Standards

- Keep controllers thin.
- Use request and response DTOs.
- Apply validation.
- Use consistent HTTP responses.
- Apply authentication and authorization.
- Use centralized exception handling.

## Implementation Workflow

Before implementation:

1. Inspect the relevant code.
2. Identify affected projects.
3. Explain the implementation plan.
4. Identify database changes.
5. Implement the approved design.
6. Build the solution.
7. Run tests.
8. Review the final changes.

Do not modify unrelated modules.
