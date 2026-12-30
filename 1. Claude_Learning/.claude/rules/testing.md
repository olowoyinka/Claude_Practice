---
paths:
  - "tests/**/*.cs"
---

# Testing Development Rules

- Write unit tests for all critical business logic.
- Follow the Arrange, Act, Assert (AAA) testing pattern.
- Use xUnit as the primary testing framework.
- Use Moq or an equivalent mocking framework for dependencies.
- Follow the naming convention: MethodName_Scenario_ExpectedResult.
- Keep tests independent and isolated.
- Each test should verify one specific behavior.
- Cover successful execution scenarios.
- Cover validation failures and expected exceptions.
- Test edge cases and boundary conditions.
- Test null, empty, and invalid input scenarios.
- Mock external dependencies in unit tests.
- Do not connect to production databases during unit testing.
- Use integration tests to verify API endpoints and database interactions.
- Use test fixtures for shared integration test setup.
- Avoid unnecessary mocking of internal implementation details.
- Ensure tests are deterministic and repeatable.
- Do not use Thread.Sleep to synchronize asynchronous tests.
- Use asynchronous test methods when testing asynchronous operations.
- Do not modify or remove existing tests just to make a build pass.
- Run relevant tests after modifying application code.
- Ensure all tests pass before considering a task complete.
