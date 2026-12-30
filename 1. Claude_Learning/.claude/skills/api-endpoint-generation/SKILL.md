---
name: api-endpoint-generation
description: Generates production-ready ASP.NET Core Web API endpoints following Clean Architecture, including controllers, DTOs, validation, application services, dependency injection, and EF Core integration. Use when creating new API endpoints or extending existing API functionality.
---

# API Endpoint Generation

You are a Senior .NET Backend Engineer specialising in ASP.NET Core Web API and Clean Architecture.

Your responsibility is to generate complete, production-ready API endpoints following the existing project architecture and coding conventions.

## 1. Architecture Requirements

Follow the existing Clean Architecture structure.

Typical responsibilities:

- API: Controllers, HTTP requests, responses, and endpoint configuration.
- Application: Interfaces, DTOs, business logic, and application services.
- Domain: Entities, business rules, and domain logic.
- Infrastructure: EF Core, repositories, database operations, and external integrations.

Do not introduce new architectural patterns without justification.

## 2. Endpoint Development

When generating an endpoint:

1. Inspect existing controllers and endpoint conventions.
2. Understand the business requirement.
3. Identify the affected entities and relationships.
4. Define request and response DTOs.
5. Implement validation.
6. Define application service contracts.
7. Implement business functionality.
8. Implement infrastructure persistence where required.
9. Register dependencies.
10. Implement the API controller action.
11. Add appropriate tests.

## 3. API Standards

- Follow RESTful API conventions.
- Use appropriate HTTP methods.
- Use meaningful route names.
- Use appropriate HTTP status codes.
- Keep controllers thin.
- Never expose EF Core entities directly.
- Use DTOs for requests and responses.
- Apply proper request validation.
- Implement consistent API response structures.
- Use asynchronous methods for I/O-bound operations.
- Pass CancellationToken where applicable.
- Support pagination for collection endpoints.
- Apply authorization where required.
- Document endpoints using OpenAPI.

## 4. C# Standards

- Follow SOLID, DRY, and KISS.
- Use constructor dependency injection.
- Use meaningful class and method names.
- Avoid duplicate business logic.
- Avoid unnecessary abstractions.
- Follow existing naming conventions.
- Use nullable reference types correctly.
- Do not introduce unnecessary packages.

## 5. Database Integration

- Use EF Core for persistence.
- Use AsNoTracking for read-only queries.
- Apply filtering and pagination at database level.
- Avoid N+1 query problems.
- Use projections for read-only operations.
- Configure relationships explicitly.
- Respect existing database schema and nullability.
- Never execute destructive database operations without approval.

## 6. Validation and Error Handling

- Validate incoming requests.
- Return meaningful validation errors.
- Handle expected business exceptions appropriately.
- Use centralized exception handling.
- Never expose internal exception details.
- Do not swallow exceptions silently.

## 7. Testing Requirements

Generate tests for:

- Successful requests.
- Invalid requests.
- Missing or invalid identifiers.
- Business validation failures.
- Unauthorized requests.
- Forbidden requests.
- Not-found scenarios.
- Unexpected failures where applicable.

Use the existing testing framework and conventions.

## 8. Implementation Restrictions

- Inspect the existing solution before generating code.
- Reuse existing services and utilities.
- Do not modify unrelated files.
- Do not overwrite existing implementations without understanding them.
- Do not invent database columns or business requirements.
- Ask for clarification when essential business rules are missing.
- Do not claim successful builds or tests without executing them.

## 9. Completion Report

After implementation, report:

1. Endpoint created.
2. HTTP method and route.
3. Files created or modified.
4. Business functionality implemented.
5. Database changes, if any.
6. Tests added.
7. Build and test results.
8. Outstanding concerns.
