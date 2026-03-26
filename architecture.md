# Architecture Rules

## Class Design

- Code to interfaces, not implementations.
- Classes and methods: small, single-purpose.
- Keep methods small; extract helpers when complexity grows.

## Spring Dependency Injection

- Constructor injection only. No `@Autowired`. No `new` for managed beans.
- Max 5 constructor arguments per Spring bean. If you exceed this, the class is doing too much — split it.

## Layer Architecture

- Service layer required between RestControllers and repositories. Controllers never call repositories directly.
- RestControllers return `ResponseEntity<>` wrapping presentation DTOs, never entity objects.

## Lombok

- Use `@Slf4j` for logging.
- Use Lombok annotations for getters, setters, constructors, `hashCode`, `equals`.
- Prefer `@Value` for immutable DTOs where applicable.
