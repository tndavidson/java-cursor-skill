# Logging Rules

## Log Levels

- **DEBUG** — Log in every logical branch (`if`/`else`/`switch` arms). This is the primary diagnostic level.
- **INFO/WARN** — Only for startup or scheduled tasks. Never on the transactional path.
- **ERROR** — All exceptions logged at ERROR and rethrown, unless explicitly swallowed with a comment explaining why.

## Implementation

- Use `@Slf4j` (Lombok) for the logger. No manual `LoggerFactory.getLogger()` calls.
- Use parameterized messages (`log.debug("Processing order {}", orderId)`) — never string concatenation.
