---
name: refactor-service
description: Refactors existing .NET 10 application services, repositories, controllers and business logic while preserving existing functionality and API contracts. Use when improving maintainability, reducing complexity, removing duplication or applying SOLID and Clean Architecture principles.
---

# Service Refactoring

## Objective

Improve the internal structure, readability, maintainability and testability of existing .NET services without changing their intended business behavior.

## 1. Analyze Existing Implementation

Before refactoring:

- Inspect the complete service implementation.
- Identify dependencies.
- Understand business rules.
- Review calling methods.
- Identify database interactions.
- Inspect existing interfaces.
- Review related tests.
- Identify potential side effects.

Do not refactor based on isolated code snippets when surrounding implementation is necessary.

## 2. Refactoring Principles

Follow:

- Single Responsibility Principle.
- Open/Closed Principle.
- Liskov Substitution Principle.
- Interface Segregation Principle.
- Dependency Inversion Principle.
- DRY.
- KISS.
- Separation of Concerns.

Apply these principles pragmatically.

Do not introduce abstractions without a meaningful purpose.

## 3. Service Responsibilities

Review services for:

- Excessive method length.
- Multiple unrelated responsibilities.
- Duplicate business logic.
- Deep conditional nesting.
- Complex LINQ expressions.
- Excessive dependencies.
- Repeated database operations.
- Inconsistent exception handling.
- Unclear naming.

Break responsibilities into focused methods or services when justified.

## 4. Repository Refactoring

Review:

- Query duplication.
- Inefficient queries.
- Unnecessary entity tracking.
- Repeated database calls.
- Incorrect repository responsibilities.
- Transaction boundaries.
- Data access leakage into controllers.

Preserve existing persistence behavior unless changes are explicitly required.

## 5. Async and Cancellation

- Prefer async database and I/O operations.
- Propagate CancellationToken.
- Avoid .Result and .Wait().
- Avoid async void.
- Avoid unnecessary Task.Run().
- Use ConfigureAwait only where appropriate for the application context.

## 6. Nullability and Error Handling

- Respect nullable reference types.
- Avoid unnecessary null-forgiving operators.
- Validate inputs at appropriate boundaries.
- Preserve existing exception semantics.
- Avoid broad catch blocks that hide failures.
- Use centralized exception handling where established.

## 7. API and Business Logic Preservation

Ensure refactoring does not unintentionally change:

- API routes.
- HTTP status codes.
- Request contracts.
- Response contracts.
- Business validation.
- Authorization.
- Database behavior.
- Existing integrations.
- Transaction boundaries.

Any intended behavioral change must be explicitly identified.

## 8. Database Refactoring

- Preserve query semantics.
- Avoid unnecessary materialization.
- Use projections.
- Review generated SQL where necessary.
- Avoid introducing N+1 queries.
- Preserve transaction integrity.
- Avoid unintended schema changes.

## 9. Testing

Before and after refactoring:

- Identify existing test coverage.
- Add tests for critical behavior where needed.
- Verify existing tests.
- Test boundary conditions.
- Verify error scenarios.
- Check API compatibility.

## 10. Refactoring Workflow

1. Understand the existing implementation.
2. Identify measurable problems.
3. Establish expected behavior.
4. Propose the refactoring approach.
5. Implement incremental changes.
6. Run relevant tests.
7. Build the solution.
8. Compare behavior before and after.
9. Report remaining concerns.

Avoid combining unrelated refactoring activities in one change.

## Related Skills

- dotnet-crud for CRUD implementation.
- code-review for refactoring validation.
- debug-api for resolving defects.
- performance-review for optimization.

## Restrictions

- Do not change business behavior unintentionally.
- Do not introduce unnecessary design patterns.
- Do not remove existing functionality without approval.
- Do not modify public contracts without approval.
- Do not perform unrelated refactoring.
- Do not claim performance improvements without supporting evidence.

## Completion Report

Provide:

- Original implementation problems.
- Refactoring objectives.
- Files modified.
- Structural improvements.
- Behavior preservation details.
- Tests executed.
- Build results.
- Remaining technical debt.
