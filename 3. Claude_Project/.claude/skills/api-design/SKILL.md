---
name: api-design
description: Designs, implements and improves enterprise ASP.NET Core REST APIs using .NET 10. Use when creating controllers, endpoints, request and response DTOs, API versioning, validation, authentication, authorization, pagination or API response contracts.
---

# Enterprise API Design

## Objective

Design secure, consistent, maintainable and scalable RESTful APIs following enterprise engineering standards.

## Technology Standards

- .NET 10
- ASP.NET Core Web API
- C#
- REST principles
- OpenAPI
- Dependency Injection
- JWT authentication
- Policy-based authorization

## 1. API Architecture

Follow the existing Clean Architecture structure.

Responsibilities:

- API: HTTP endpoints, middleware and request handling.
- Application: Business logic, interfaces and DTOs.
- Domain: Entities and business rules.
- Infrastructure: Database and external integrations.

Controllers must not contain business logic.

## 2. RESTful Endpoint Design

Use resource-oriented naming.

| Method | Endpoint | Purpose |
|---|---|---|
| POST | /api/employees | Create |
| GET | /api/employees | Retrieve collection |
| GET | /api/employees/{id} | Retrieve one |
| PUT | /api/employees/{id} | Update |
| PATCH | /api/employees/{id} | Partial update |
| DELETE | /api/employees/{id} | Delete |

Requirements:

- Use plural resource names.
- Use meaningful route parameters.
- Avoid verbs in resource URLs unless representing an action.
- Use appropriate HTTP methods.
- Maintain backward compatibility.

## 3. HTTP Status Codes

| Status | Purpose |
|---|---|
| 200 | Successful request |
| 201 | Resource created |
| 202 | Accepted for processing |
| 204 | Successful request without response body |
| 400 | Invalid request |
| 401 | Authentication required |
| 403 | Permission denied |
| 404 | Resource not found |
| 409 | Resource conflict |
| 422 | Business validation failure, where adopted |
| 500 | Unexpected server error |

Use CreatedAtAction or an equivalent location-aware response for resource creation where appropriate.

## 4. Request and Response Contracts

- Use dedicated request DTOs.
- Use dedicated response DTOs.
- Never expose persistence entities directly.
- Avoid returning sensitive properties.
- Keep response structures consistent.
- Use nullable properties appropriately.
- Avoid unnecessary nested response objects.

Follow existing project response conventions.

## 5. Validation

Validate:

- Required fields.
- String lengths.
- Email formats.
- Numeric ranges.
- GUID values.
- Business constraints.
- Related entity existence.

Use the existing validation framework.

Do not duplicate validation logic across controllers and services.

## 6. Authentication and Authorization

- Apply authentication to protected endpoints.
- Use authorization policies where appropriate.
- Apply role-based or permission-based authorization.
- Validate resource ownership.
- Prevent insecure direct object references.
- Never trust tenant or user identifiers supplied by clients without verification.
- Never expose tokens or credentials.

## 7. Pagination and Filtering

Collection endpoints should support pagination where appropriate.

Recommended parameters:

- pageNumber
- pageSize
- search
- sortBy
- sortDirection

Requirements:

- Apply filtering in the database.
- Enforce maximum page sizes.
- Validate sorting fields.
- Avoid unbounded queries.
- Return consistent pagination metadata.

## 8. API Versioning

- Follow the existing API versioning strategy.
- Avoid breaking existing consumers.
- Introduce new versions for incompatible contract changes.
- Document deprecated endpoints.

## 9. OpenAPI Documentation

Document:

- Endpoint purpose.
- Request parameters.
- Request bodies.
- Response schemas.
- Status codes.
- Authentication requirements.
- Validation errors.

Keep Swagger/OpenAPI documentation accurate.

## 10. Performance and Reliability

- Use asynchronous endpoints.
- Support CancellationToken.
- Avoid unnecessary database calls.
- Use caching only where appropriate.
- Avoid synchronous blocking operations.
- Apply appropriate rate limiting.
- Handle external service failures.
- Use idempotency controls for operations that require them.

## 11. Testing

Verify:

- Successful requests.
- Invalid requests.
- Authentication failures.
- Authorization failures.
- Missing resources.
- Conflict responses.
- Pagination.
- API contract compatibility.

## Related Skills

- dotnet-crud for CRUD implementation.
- code-review for API review.
- debug-api for endpoint troubleshooting.
- performance-review for API optimization.

## Restrictions

- Never expose internal exceptions.
- Never expose sensitive database fields.
- Never bypass authorization.
- Never change existing API contracts without evaluating compatibility.
- Never introduce unnecessary API abstractions.

## Completion Report

Provide:

- Endpoints created or modified.
- HTTP methods and status codes.
- Request and response contracts.
- Authentication and authorization changes.
- Validation rules.
- Tests performed.
- Breaking changes, if any.
