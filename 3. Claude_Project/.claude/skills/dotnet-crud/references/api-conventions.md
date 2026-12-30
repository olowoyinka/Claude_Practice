# API Development Conventions

## RESTful API Design

Use resource-oriented endpoint naming.

Example:

| Method | Endpoint | Purpose |
|---|---|---|
| POST | /api/employees | Create employee |
| GET | /api/employees | Get employees |
| GET | /api/employees/{id} | Get employee |
| PUT | /api/employees/{id} | Update employee |
| DELETE | /api/employees/{id} | Delete employee |

## Controller Conventions

- Controllers must remain thin.
- Controllers must delegate business logic to application services.
- Use constructor injection.
- Use asynchronous methods.
- Accept CancellationToken.
- Apply authorization policies where required.

## HTTP Status Codes

| Status | Usage |
|---|---|
| 200 | Successful retrieval or update |
| 201 | Successful creation |
| 204 | Successful deletion |
| 400 | Invalid request |
| 401 | Unauthenticated |
| 403 | Unauthorized |
| 404 | Resource not found |
| 409 | Duplicate or conflicting resource |
| 500 | Unexpected server error |

## Request and Response

- Never expose domain entities directly.
- Use dedicated request and response DTOs.
- Validate all incoming requests.
- Use consistent property naming.
- Avoid returning unnecessary database fields.

## Pagination

Collection endpoints should support:

- PageNumber
- PageSize
- Search
- Sorting

Do not retrieve unbounded datasets.

## Security

- Use authentication and authorization.
- Validate user permissions at the appropriate application boundary.
- Never expose sensitive information.
- Never trust client-provided ownership or tenant identifiers without verification.
