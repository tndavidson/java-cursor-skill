# Style Rules

## Formatting

- Indentation: spaces only, never tabs.
- Blank lines before and after code blocks for readability.
- Braces required on all `if`/`for`/`while`, even single-line bodies.
- One statement per line. Prefer early returns over deep nesting.
- Line length under configured max; wrap fluently on builder/stream chains.

## Naming and Imports

- `var` for local variables when type is obvious from context.
- Variable names: fully spelled out, meaningful. No abbreviations.
- No wildcard imports. Keep imports grouped and alphabetical.

## Strings

- No string concatenation in loops — use `StringBuilder` or streams.

## Null Safety and Resource Management

- Validate inputs with `Objects.requireNonNull` before dereferencing.
- Use try-with-resources for all `Closeable`/stream objects.
- Don't ignore return values from `Files.delete`, `List.remove`, etc.
- Never expose mutable internals — return copies or unmodifiable views.
- Defensive copy in constructors/setters for arrays and collections.

## Concurrency and Correctness

- Correct `equals`/`hashCode` contracts. No boxed `==` comparisons.
- Consider thread safety for shared mutable state.
- No unused locals, parameters, or dead code.
- No empty catch blocks. If intentionally ignored, add a comment explaining why.
- Don't catch generic `Exception`/`Throwable` unless absolutely necessary.
