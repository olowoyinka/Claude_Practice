---
paths:
  - "src/**/*.cs"
---

# Security Development Rules

- Follow OWASP Top 10 security recommendations.
- Follow OWASP API Security Top 10 guidelines.
- Never hardcode passwords, API keys, tokens, or connection strings.
- Store sensitive configuration in secure configuration providers.
- Never commit secrets or credentials to source control.
- Enforce authentication on protected endpoints.
- Enforce authorization at the appropriate resource and operation level.
- Apply role-based or policy-based authorization where appropriate.
- Never rely exclusively on frontend authorization.
- Validate and sanitize untrusted input.
- Prevent SQL injection by using parameterized queries.
- Avoid dynamically constructing SQL queries using untrusted input.
- Never expose sensitive information in API responses.
- Do not log passwords, access tokens, refresh tokens, or sensitive personal data.
- Use HTTPS for all external API communications.
- Apply appropriate CORS policies.
- Implement rate limiting on sensitive and publicly accessible endpoints.
- Use secure password hashing mechanisms; never store plaintext passwords.
- Apply proper token validation, including issuer, audience, signature, and expiration.
- Protect against mass assignment by explicitly mapping request DTOs.
- Apply least-privilege principles to database and application permissions.
- Keep dependencies updated and address known vulnerabilities.
- Use secure error handling without exposing internal implementation details.
- Review security implications before introducing new external dependencies.
