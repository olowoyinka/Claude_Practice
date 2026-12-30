---
paths:
  - "src/EmployeeManagement.API/**/*.cs"
---

# ASP.NET CORE API RULES

Use controller-based ASP.NET Core Web API.

## Controllers

- Keep controllers thin.
- Inject application service interfaces.
- Never inject repositories into controllers.
- Never put database queries inside controllers.
- Do not expose EF entities.

## HTTP

Use appropriate status codes.

POST: 201 Created.

GET: 200 OK.

PUT: 200 OK or 204 No Content.

DELETE: 204 No Content.

Invalid requests: 400 Bad Request.

Missing resources: 404 Not Found.

Business conflicts: 409 Conflict.

## Security

- Apply authorization.
- Validate request models.
- Do not expose internal exception details.
- Avoid sensitive information in responses.
