---
paths:
  - "tests/**/*.cs"
---

# TESTING RULES

Use xUnit.

Follow Arrange, Act, Assert.

Test actual application behaviour.

Include:

- Successful scenarios.
- Invalid input.
- Missing records.
- Business rule violations.
- Boundary conditions.
- Database behaviour.

Use mocks only when appropriate.

Prefer realistic integration tests for persistence
and HTTP pipeline behaviour.

Never modify production source merely to satisfy
an incorrect test expectation.
