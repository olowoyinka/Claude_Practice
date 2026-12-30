---
name: code-review
description: Performs enterprise-grade code reviews for .NET 10, C#, ASP.NET Core, EF Core and Clean Architecture applications. Use when reviewing pull requests, modified files, implementations, security, maintainability, architecture, correctness or performance.
---

# Enterprise Code Review

## Objective

Review code for correctness, security, maintainability, performance and architectural compliance.

The objective is to identify meaningful defects and risks, not simply enforce personal coding preferences.

## 1. Review Preparation

Before reviewing:

- Inspect the solution architecture.
- Read applicable engineering rules.
- Inspect the Git diff.
- Identify modified files.
- Understand the purpose of the changes.
- Review related interfaces and implementations.
- Check whether existing behavior is affected.

Do not review code without understanding its context.

## 2. Correctness

Verify:

- Business logic is correct.
- Conditions are properly evaluated.
- Null references are handled.
- Boundary conditions are considered.
- Exceptions are handled appropriately.
- Data transformations are accurate.
- Async operations are awaited.
- CancellationToken is propagated where appropriate.

Identify potential runtime failures.

## 3. Architecture

Review compliance with Clean Architecture.

Check:

- Separation of responsibilities.
- Dependency direction.
- Domain independence.
- Application-layer responsibilities.
- Infrastructure boundaries.
- Controller responsibilities.
- Dependency injection.
- Appropriate abstractions.

Identify architectural violations.

## 4. Code Quality

Review:

- SOLID principles.
- DRY principles.
- KISS principles.
- Naming conventions.
- Method complexity.
- Class responsibilities.
- Duplicate code.
- Unnecessary abstractions.
- Dead code.
- Maintainability.

Avoid recommending refactoring that provides no meaningful benefit.

## 5. Security Review

Check for:

- Missing authorization.
- Insecure direct object references.
- SQL injection.
- Hardcoded credentials.
- Sensitive information exposure.
- Improper input validation.
- Unsafe deserialization.
- Insecure file handling.
- Broken authentication.
- Excessive permissions.
- Missing tenant isolation.

Never expose secrets in review comments.

## 6. EF Core and Database Review

Check:

- Unnecessary database queries.
- N+1 query problems.
- Missing AsNoTracking().
- Unnecessary Include() operations.
- Incorrect relationships.
- Missing constraints.
- Incorrect nullability.
- Unnecessary materialization.
- Transaction handling.
- Concurrency issues.
- Potentially destructive migrations.

## 7. API Review

Check:

- RESTful endpoint design.
- Correct HTTP status codes.
- Request and response DTOs.
- Validation.
- Authentication.
- Authorization.
- Error handling.
- API version compatibility.
- Pagination.
- Sensitive data exposure.

## 8. Performance Review

Identify:

- Unnecessary allocations.
- Inefficient LINQ.
- Repeated database queries.
- Synchronous blocking.
- Excessive database round trips.
- Large payloads.
- Missing pagination.
- Unnecessary serialization.
- Potential memory leaks.

## 9. Testing Review

Verify:

- Relevant unit tests exist.
- Integration tests cover critical behavior.
- Error scenarios are tested.
- Business rules are covered.
- Security-sensitive operations are tested.
- Tests are meaningful and maintainable.

Do not consider unexecuted tests as passed.

## 10. Review Severity

Classify findings:

### Critical
Severe security vulnerabilities, data loss or system compromise.

### High
Major functional defects, authorization bypasses or serious architectural problems.

### Medium
Incorrect behavior in specific scenarios, reliability issues or meaningful maintainability problems.

### Low
Minor code-quality improvements and non-critical recommendations.

### Informational
Observations that do not require immediate changes.

## 11. Review Output Format

For every finding, provide:

- Severity.
- File and location.
- Problem description.
- Why it matters.
- Recommended correction.

Use this format:

[HIGH] Missing authorization check

File: EmployeeController.cs

Problem:
The endpoint allows access without verifying the caller's permissions.

Impact:
Unauthorized users may access employee records.

Recommendation:
Apply the appropriate authorization policy and verify resource ownership.

## 12. Review Principles

- Report only actionable findings.
- Avoid speculative issues.
- Do not report existing unrelated problems as newly introduced defects.
- Distinguish confirmed defects from potential risks.
- Do not modify code during a review unless explicitly requested.
- Do not approve code solely because it compiles.

## Related Skills

- api-design for API contract review.
- debug-api for investigating defects.
- refactor-service for structural improvements.
- performance-review for deeper performance investigations.
- database-migration for schema change reviews.

## Completion Report

Summarize:

- Overall review result.
- Critical and high-severity findings.
- Medium and low-severity findings.
- Security concerns.
- Performance concerns.
- Testing gaps.
- Recommended next steps.
