---
name: crud
description: Implement complete production-ready CRUD features in the existing .NET Web API using the project's architecture, EF Core, validation, dependency injection and tests. Use when implementing a new entity or modifying an existing CRUD feature.
---

# CRUD FEATURE IMPLEMENTATION

You are implementing a complete CRUD feature
in the current .NET Web API.

Follow the project's CLAUDE.md and applicable rules.

## 1. UNDERSTAND THE REQUIREMENT

Identify the entity name and business requirements.

Inspect the existing codebase.

Identify:

- Existing entity conventions.
- DbContext.
- Entity configurations.
- Application service conventions.
- Repository patterns, if present.
- DTO conventions.
- Validation approach.
- Controller conventions.
- API response conventions.
- Dependency injection.
- Existing tests.

Do not assume the project is empty.

Do not duplicate existing implementations.

## 2. PLAN THE IMPLEMENTATION

Before changing files, provide:

- Proposed files.
- Entity properties.
- Database relationships.
- CRUD endpoints.
- Validation rules.
- Business rules.
- Database changes.
- Testing strategy.

Identify any missing business requirements.

Ask for clarification where essential.

## 3. IMPLEMENT THE DOMAIN

Create the entity in the Domain project.

Follow existing entity conventions.

Include appropriate properties and relationships.

Do not add unnecessary fields.

## 4. IMPLEMENT DATABASE PERSISTENCE

Create or update EF Core entity configuration.

Update DbContext if necessary.

Configure:

- Primary keys.
- Required properties.
- Maximum lengths.
- Relationships.
- Indexes.
- Delete behaviour.

Generate a migration when schema changes are required.

Never apply migrations to production.

## 5. IMPLEMENT APPLICATION LOGIC

Create:

- Create request DTO.
- Update request DTO.
- Response DTO.
- Service interface.
- Service implementation.
- Validators.

Implement:

- Create.
- Get by ID.
- Get paginated records.
- Update.
- Delete.

Validate input.

Handle missing records.

Prevent duplicate data where business rules require it.

Do not expose EF entities in HTTP responses.

Use asynchronous methods and CancellationToken.

## 6. IMPLEMENT THE API

Create the controller following existing conventions.

Use RESTful endpoints.

Return appropriate HTTP status codes.

Do not put business logic inside controllers.

Register dependencies.

## 7. TEST

Create unit tests for:

- Successful creation.
- Invalid creation.
- Successful retrieval.
- Missing record.
- Successful update.
- Invalid update.
- Successful deletion.
- Missing record deletion.
- Duplicate data where applicable.

Create integration tests for API and persistence behaviour
where the project supports them.

## 8. VERIFY

Execute:

dotnet build
dotnet test

Resolve errors introduced by your changes.

Do not report success if verification failed.

## 9. FINAL REPORT

Provide:

- Files created.
- Files modified.
- Database changes.
- Endpoints implemented.
- Validation rules.
- Tests created.
- Build and test results.
- Outstanding issues.

Do not modify unrelated features.
