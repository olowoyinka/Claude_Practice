---
paths:
  - "src/EmployeeManagement.Application/**/*.cs"
---

# Application Development Rules

- Follow Clean Architecture principles.
- Keep business logic within the Application layer.
- Do not reference the Infrastructure or API layers.
- Define service contracts and interfaces in the Application layer.
- Implement service interfaces in the appropriate layer.
- Use DTOs to transfer data between application boundaries.
- Do not expose Infrastructure entities or implementation details.
- Follow SOLID principles.
- Keep classes focused on a single responsibility.
- Avoid large classes and methods with multiple responsibilities.
- Use dependency injection for service dependencies.
- Prefer constructor injection over service locator patterns.
- Use asynchronous methods for I/O-bound operations.
- Pass CancellationToken through asynchronous workflows where applicable.
- Apply business validation before executing operations.
- Avoid duplicating business rules across services.
- Use meaningful names for classes, methods, properties, and variables.
- Keep methods small, readable, and maintainable.
- Avoid unnecessary abstractions and overengineering.
- Do not swallow exceptions silently.
- Use structured logging where appropriate.
- Avoid coupling application logic to database-specific implementations.
