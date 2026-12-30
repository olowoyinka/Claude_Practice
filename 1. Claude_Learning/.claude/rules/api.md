---
paths:
  - "src/EmployeeManagement.API/**/*.cs"
---

# API Development Rules

- Follow RESTful API design principles.
- Use appropriate HTTP methods (GET, POST, PUT, PATCH, DELETE).
- Use meaningful and consistent endpoint naming conventions.
- Use appropriate HTTP status codes for all responses.
- Keep controllers thin; delegate business logic to the Application layer.
- Do not implement business logic inside controllers.
- Use DTOs for request and response models.
- Never expose database entities directly through API responses.
- Validate incoming requests before processing.
- Use dependency injection instead of manually instantiating services.
- Use asynchronous methods for I/O-bound operations.
- Pass CancellationToken to asynchronous operations where applicable.
- Keep API response structures consistent across endpoints.
- Use pagination for endpoints returning large datasets.
- Implement centralized exception handling middleware.
- Do not expose internal exception details or stack traces to clients.
- Document public endpoints using OpenAPI/Swagger.
- Avoid duplicate endpoint logic.
- Use appropriate API versioning when required.
