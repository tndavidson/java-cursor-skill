# Testing Rules

## Framework

- JUnit 5 + Mockito for mocking + AssertJ for assertions.
- No other assertion libraries. No JUnit 4 vintage.

## Unit Test Design

- Unit tests test one class only. All dependencies are mocked.
- Tests are never `@Disabled` or skipped.
- Follow the arrange-act-assert pattern. One logical assertion per test method.
- Test method names describe the behavior: `shouldReturnEmptyList_whenNoOrdersExist`.

## Documentation

- Javadoc on public/protected members; ensure `@param`/`@return` tags match signatures.
- Update Javadoc whenever method signatures or behavior changes.

## Quality Gates

- Fix all Checkstyle, PMD, and SpotBugs violations. Never suppress warnings.
- If JaCoCo coverage thresholds fail, add tests until they pass.
- If PIT mutation thresholds fail, strengthen assertions until they pass.
