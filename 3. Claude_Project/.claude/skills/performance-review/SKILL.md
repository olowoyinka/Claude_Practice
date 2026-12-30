---
name: performance-review
description: Analyzes and optimizes performance in enterprise .NET 10 applications, including ASP.NET Core APIs, EF Core, SQL Server, LINQ, memory usage, concurrency and external integrations. Use when investigating slow endpoints, inefficient queries, high resource consumption or application scalability.
---

# Enterprise .NET Performance Review

## Objective

Identify, measure and resolve performance bottlenecks in .NET applications while preserving correctness, security and maintainability.

## Technology Standards

- .NET 10
- ASP.NET Core Web API
- Entity Framework Core
- SQL Server
- LINQ
- Async/Await
- Application monitoring and profiling

## 1. Performance Assessment

Before optimization:

- Understand the application architecture.
- Identify the affected endpoint or service.
- Inspect the implementation.
- Review database interactions.
- Identify external dependencies.
- Examine logs and metrics where available.
- Establish baseline measurements.
- Identify the expected performance target.

Do not assume the most complex-looking code is the bottleneck.

## 2. API Performance

Review:

- Endpoint execution time.
- Middleware overhead.
- Serialization costs.
- Response payload size.
- External HTTP requests.
- Database round trips.
- Thread blocking.
- Concurrency handling.
- Rate limiting.
- Caching opportunities.

Use asynchronous I/O operations.

Avoid synchronous blocking operations.

## 3. EF Core Optimization

Review:

- N+1 queries.
- Unnecessary Include() and ThenInclude().
- Missing AsNoTracking().
- Excessive entity materialization.
- Unnecessary SaveChangesAsync() calls.
- Repeated database queries.
- Inefficient LINQ expressions.
- Client-side evaluation.
- Large result sets.
- Missing pagination.

Prefer:

- Select() projections.
- Database-side filtering.
- AsNoTracking() for read-only operations.
- Properly scoped queries.
- Bounded result sets.
- Appropriate batching.

Use ExecuteUpdateAsync() and ExecuteDeleteAsync() where appropriate and supported.

## 4. SQL Server Optimization

Investigate:

- Missing indexes.
- Inefficient execution plans.
- Table scans.
- Expensive joins.
- Lock contention.
- Deadlocks.
- Long-running queries.
- Incorrect data types.
- Excessive query complexity.
- Parameter-sensitive query behavior.

Review execution plans before recommending index changes.

Avoid adding indexes without evaluating their write and storage costs.

## 5. Memory Optimization

Review:

- Large object allocations.
- Excessive object materialization.
- Unnecessary collections.
- Memory retention.
- Event subscription leaks.
- Large payload processing.
- Repeated serialization.
- Unnecessary string allocations.

Use streaming for large data transfers where appropriate.

Do not introduce pooling without evidence that it provides value.

## 6. Caching

Evaluate caching where repeated expensive operations justify it.

Consider:

- IMemoryCache.
- Distributed caching.
- Redis.
- HTTP response caching.
- Cache invalidation.
- Cache expiration.
- Cache consistency.

Never cache sensitive user data without appropriate isolation.

Ensure cache keys include tenant or user scope where necessary.

## 7. Concurrency and Scalability

Review:

- Thread pool starvation.
- Blocking operations.
- Database connection usage.
- Excessive parallelism.
- Lock contention.
- External service limits.
- Background processing.
- Resource disposal.

Avoid uncontrolled Task.WhenAll() operations against databases or external services.

## 8. External Integrations

Review:

- HTTP connection reuse.
- HttpClient configuration.
- Request timeouts.
- Retry policies.
- Circuit breakers.
- Response sizes.
- External service latency.

Use IHttpClientFactory where appropriate.

Avoid retrying non-idempotent operations without appropriate safeguards.

## 9. Measurement and Verification

Use appropriate measurement techniques:

- BenchmarkDotNet for isolated code benchmarks.
- Application performance monitoring.
- Structured application logs.
- SQL Server execution plans.
- Database query metrics.
- Load testing.
- Memory profiling.

Compare results before and after optimization.

Do not claim an optimization is successful without verification.

## 10. Optimization Workflow

1. Identify the performance concern.
2. Establish a baseline.
3. Locate the bottleneck.
4. Investigate the root cause.
5. Propose an optimization.
6. Evaluate correctness and trade-offs.
7. Implement the change.
8. Run tests.
9. Measure performance again.
10. Document results.

Prioritize high-impact improvements.

## 11. Performance Prioritization

Classify findings:

### Critical
Performance issues causing system instability or service unavailability.

### High
Major bottlenecks affecting important business operations.

### Medium
Meaningful inefficiencies affecting response times or resource consumption.

### Low
Minor optimization opportunities with limited measurable impact.

## Related Skills

- debug-api for investigating performance-related failures.
- code-review for optimization review.
- refactor-service for structural improvements.
- dotnet-crud for optimizing generated CRUD implementations.
- database-migration for database indexing and schema changes.

## Restrictions

- Do not sacrifice correctness for speed.
- Do not remove security checks to improve performance.
- Do not introduce caching without an invalidation strategy.
- Do not change database indexes without evaluating their impact.
- Do not introduce uncontrolled concurrency.
- Do not claim improvements without measurements.
- Do not modify production infrastructure without approval.

## Completion Report

Provide:

- Performance problem.
- Baseline measurements.
- Identified bottleneck.
- Root cause.
- Optimization implemented.
- Files modified.
- Before-and-after measurements.
- Tests performed.
- Remaining performance risks.
