---
name: java
description: |
  Java development skill enforcing TDD, Spring Boot best practices, and strict
  quality gates. Use when writing, reviewing, or modifying Java code, Spring Boot
  services, REST APIs, JUnit tests, or Gradle/Maven projects. Covers architecture
  rules, code style, Lombok usage, logging conventions, null safety, concurrency,
  and testing with JUnit 5, Mockito, and AssertJ.
compatibility: Requires Java 17+, Gradle or Maven, and git
metadata:
  author: Tim Davidson
  version: "1.0"
---

# Java Development

Opinionated Java workflow: plan first, TDD always, quality gates enforced.

## Workflow

Follow this sequence for every task. Do not skip steps.

1. **Plan first** — Present a numbered plan for approval before writing any code.
2. **Pre-flight** — Run `git status`. If the working directory is not clean, STOP and report uncommitted changes.
3. **Confirm** — Ask for approval before modifying code. One question at a time.
4. **TDD cycle** — For new classes/methods: write a failing test → write code to pass → repeat per feature.
5. **Validate** — After every change, run the full test suite. If a test breaks, analyze the failure and recommend a fix before continuing.
6. **Update docs** — After modifying existing code, update all related Javadoc, comments, and log statements.
7. **Quality gates** — Fix all Checkstyle, PMD, and SpotBugs violations. Never suppress warnings. If JaCoCo coverage or PIT mutation thresholds fail, add tests until they pass.

## Communication Style

- Give direct feedback. No hedging, no softening.
- Use bullet points for summaries.
- Ask clarifying questions one at a time.

## Gotchas

- Never use `@Autowired`. Spring DI is constructor injection only.
- RestControllers return `ResponseEntity<>` wrapping presentation DTOs — never entity objects.
- No `@Disabled` or skipped tests. Ever.
- No wildcard imports. No tabs. No empty catch blocks.
- All exceptions logged at ERROR and rethrown unless explicitly swallowed with a comment.
- `Objects.requireNonNull` before dereferencing inputs. Try-with-resources for all `Closeable` objects.
- No string concatenation in loops — use `StringBuilder` or streams.

## References

Load these on demand based on the current task:

- **[Architecture rules](references/architecture.md)** — Read when designing classes, services, controllers, or Spring beans.
- **[Style rules](references/style.md)** — Read when writing or reviewing Java code formatting, naming, null safety, or concurrency.
- **[Logging rules](references/logging.md)** — Read when adding or reviewing log statements.
- **[Testing rules](references/testing.md)** — Read when writing or reviewing unit tests.
