---
name: debug-api
description: Diagnoses and resolves defects in .NET 10 ASP.NET Core Web APIs, EF Core, SQL Server, authentication, authorization, integrations and middleware. Use when investigating exceptions, HTTP errors, incorrect API responses, database failures or runtime issues.
---

# API Debugging and Troubleshooting

## Objective

Systematically identify root causes of API failures and implement reliable fixes without introducing regressions.

## Technology Standards

- .NET 10
- ASP.NET Core Web API
- C#
- EF Core
- SQL Server
- Dependency Injection
- Middleware
- Logging and monitoring

## 1. Understand the Problem

Before modifying code:

- Identify the failing endpoint.
- Capture the exception message.
- Inspect the stack trace.
- Identify the affected service.
- Determine the request conditions.
- Identify whether the issue is reproducible.
- Review recent code changes.
- Identify the affected environment.

Never assume the first visible exception is the root cause.

## 2. Diagnostic Workflow

Follow this sequence:

1. Reproduce or understand the failure.
2. Identify the failing component.
3. Trace the execution path.
4. Inspect relevant source code.
5. Inspect database queries where applicable.
6. Identify the root cause.
7. Propose the smallest safe correction.
8. Implement the fix when requested.
9. Add or update tests.
10. Verify the correction.

## 3. Common API Issues

Investigate:

- HTTP 400 errors.
- HTTP 401 errors.
- HTTP 403 errors.
- HTTP 404 errors.
- HTTP 500 errors.
- Incorrect model binding.
- Serialization errors.
- Dependency injection failures.
- Middleware configuration issues.
- Routing conflicts.
- Missing registrations.
- Invalid configuration.

## 4. EF Core and Database Issues

Investigate:

- DbContext configuration.
- Connection failures.
- Missing database columns.
- Incorrect nullability.
- Invalid relationships.
- Migration conflicts.
- Incorrect LINQ translation.
- Query performance.
- Transaction failures.
- Concurrency conflicts.
- SQL Server trigger and OUTPUT clause issues.

Inspect generated SQL when necessary.

Do not assume that an EF Core exception always originates from EF Core itself.

## 5. Authentication and Authorization

Investigate:

- JWT validation.
- Expired tokens.
- Missing claims.
- Incorrect issuer or audience.
- Authentication scheme configuration.
- Policy registration.
- Role and permission checks.
- Tenant isolation.
- Token renewal issues.

Never log access tokens or credentials.

## 6. Dependency Injection

Investigate:

- Missing service registrations.
- Incorrect service lifetimes.
- Circular dependencies.
- Constructor failures.
- Invalid configuration bindings.
- Multiple conflicting registrations.

Ensure scoped services are not incorrectly captured by singleton services.

## 7. External Integrations

Investigate:

- HTTP timeouts.
- Failed external requests.
- Authentication failures.
- Incorrect payloads.
- Retry behavior.
- Rate limiting.
- Network failures.
- AWS integration errors.

Avoid introducing unlimited retries.

## 8. Logging and Diagnostics

Use structured logging.

Capture relevant:

- Correlation IDs.
- Request identifiers.
- Exception types.
- Operation names.
- Safe diagnostic context.

Never log:

- Passwords.
- Access tokens.
- Secret keys.
- Sensitive personal information.
- Database credentials.

## 9. Fix Requirements

- Address the root cause.
- Avoid unnecessary code changes.
- Preserve existing contracts.
- Maintain backward compatibility.
- Add regression tests.
- Follow existing architecture.
- Avoid suppressing exceptions without justification.

## 10. Verification

Run:

- Relevant unit tests.
- Relevant integration tests.
- dotnet build.
- Relevant API tests.

Confirm the original failure is resolved.

## Related Skills

- code-review for fix validation.
- refactor-service for structural changes.
- performance-review for slow endpoints.
- database-migration for schema-related issues.

## Completion Report

Provide:

- Original error.
- Root cause.
- Affected components.
- Files modified.
- Implemented correction.
- Tests executed.
- Verification results.
- Remaining risks.
