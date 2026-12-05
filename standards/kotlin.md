# Kotlin Development Guidelines

_Applies to: `**/*.kt`, `**/*.kts`._ Baseline conventions for a Kotlin backend service (Spring Boot or similar). Adjust to the
project's actual framework and delete anything that conflicts with an established convention.

## Style

- Follow the official [Kotlin coding conventions](https://kotlinlang.org/docs/coding-conventions.html).
- Prefer `val` over `var`; treat mutability as something you opt into, not the default.
- Prefer data classes for simple value holders (DTOs, request/response bodies).
- Use nullable types (`String?`) deliberately — a nullable field should mean "this can genuinely
  be absent," not "I didn't check." Avoid `!!` outside of tests; handle the null case or use
  `requireNotNull`/`checkNotNull` with a message.
- Prefer sealed classes/interfaces over open class hierarchies for closed sets of outcomes
  (e.g., a result type with success/failure variants).

## Structure

- Layered structure by default: controller (or handler) → service → repository. Keep business
  logic in the service layer, not in controllers or repositories.
- Constructor injection over field injection.
- Keep a service's public surface small; prefer `internal` or `private` for implementation
  details the module doesn't need to expose.

## Testing

- Unit test services with the repository layer mocked/faked. Use integration tests (e.g.
  Testcontainers against a real or compatible Oracle instance) for anything that depends on
  actual SQL behavior — don't trust a mock to catch a SQL bug.
- Every bug fix gets a regression test that would have failed before the fix.

## Database Access

- See `oracle-sql.md` for Oracle-specific conventions. Don't hand-roll SQL string
  concatenation — use parameterized queries / the project's existing data-access layer.

## Common Pitfalls

- ❌ Using `!!` to silence a nullable-type warning instead of handling the null case.
- ❌ Catching a broad `Exception` and swallowing it instead of logging and rethrowing/mapping it.
- ❌ Adding a new dependency or framework without checking what the project already uses for the
  same purpose.
- ❌ Business logic in a controller because "it's just one line" — it grows.
