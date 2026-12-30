---
paths:
  - "src/**/*.cs"
---

# Architecture Rules

Use Clean Architecture.

## Domain

Contains:

- Entities.
- Value objects.
- Enums.
- Domain rules.

Must not depend on EF Core or ASP.NET Core.

## Application

Contains:

- Use cases.
- Application services.
- Interfaces.
- DTOs.
- Validators.

Depends on Domain.

## Infrastructure

Contains:

- DbContext.
- Repositories.
- External integrations.
- Persistence implementations.

Implements interfaces defined by inner layers.

## API

Contains:

- Controllers.
- Middleware.
- Filters.
- HTTP configuration.

Controllers must remain thin.

Do not introduce circular dependencies.
