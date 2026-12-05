# Java Development Guidelines

_Applies to: `**/*.java`._ Baseline conventions for a Java backend service (Spring Boot or similar). Adjust to the project's
actual framework and delete anything that conflicts with an established convention.

## Style

- Follow the project's existing formatter config (e.g. Checkstyle/Spotless) if one exists; don't
  introduce a second formatter.
- Favor immutability: `final` fields, immutable DTOs/records (Java 17+ `record` types for simple
  value holders) over mutable beans with setters.
- Use `Optional<T>` for a method's return type to signal "may be absent" — avoid using it for
  fields or parameters.
- Prefer explicit, narrow exceptions over catching `Exception`/`Throwable` broadly.

## Structure

- Layered structure by default: controller → service → repository. Business logic belongs in the
  service layer.
- Constructor injection over field injection (`@Autowired` on fields).
- Keep classes focused on a single responsibility; if a service class accumulates unrelated
  methods, split it.

## Testing

- Unit test services with the repository layer mocked. Use integration tests (e.g.
  Testcontainers against a real or compatible Oracle instance) for anything that depends on
  actual SQL behavior.
- Every bug fix gets a regression test that would have failed before the fix.

## Database Access

- See `oracle-sql.md` for Oracle-specific conventions. Always use parameterized
  queries (`PreparedStatement`, JPA/JDBC templates) — never string-concatenate user input into
  SQL.

## Common Pitfalls

- ❌ Catching `Exception` broadly and logging-and-swallowing instead of handling or propagating
  deliberately.
- ❌ Returning `null` instead of `Optional.empty()` from a method typed to return `Optional<T>`.
- ❌ Business logic in a controller "just this once" — it grows.
- ❌ Adding a new library for something the project's existing stack already does.
