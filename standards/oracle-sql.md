# Oracle SQL Guidelines

_Applies to: `**/*.sql`, `**/*.pck`, `**/*.pkb`, `**/*.pks`._ Baseline conventions for Oracle Database schema changes, queries, and PL/SQL. Adjust naming and
tooling to match the project's actual migration framework (Flyway, Liquibase, hand-rolled
scripts) and delete anything that conflicts with an established convention.

## Naming

- Tables: `UPPER_SNAKE_CASE`, singular or plural consistently with the rest of the schema — match
  whatever the existing schema already does rather than introducing a second convention.
- Primary keys: `<TABLE>_ID` with a sequence-backed surrogate key unless there's a strong reason
  for a natural key.
- Constraints: `PK_<table>`, `FK_<child>_<parent>`, `UQ_<table>_<column>`, `CK_<table>_<rule>`.
- Indexes: `IX_<table>_<column(s)>`.

## Schema Changes

- Every schema change is a migration script, reviewed and version-controlled — never a manual
  change applied directly against an environment.
- Migrations are additive and backward-compatible where possible (add a nullable column, backfill,
  then tighten constraints in a later migration) so a deploy and a rollback don't both require
  the same migration to have already run.
- Always test a migration against a copy of production-shaped data before it reaches a shared
  environment, not just an empty local schema.

## Queries

- Always use bind variables / parameterized queries. Never string-concatenate values — including
  values that "can't possibly be user input" — into SQL. This is both a SQL-injection risk and
  bad for Oracle's shared SQL area (cursor/plan caching).
- Avoid `SELECT *` in application code; select the columns you actually use.
- Be explicit about `NULL` handling in comparisons (`IS NULL`/`IS NOT NULL`, not `= NULL`).

## PL/SQL

- Keep PL/SQL packages focused — a package per bounded concern, not one giant package with
  every procedure in the schema.
- Use `%TYPE`/`%ROWTYPE` to keep PL/SQL variables in sync with the table definitions they
  reference.
- Exception handling: catch specific exceptions where possible; log before re-raising rather than
  swallowing.

## Common Pitfalls

- ❌ String-concatenated SQL (`'... WHERE id = ' || :id`) instead of bind variables.
- ❌ A migration that only works against an empty schema and was never tested against realistic
  data volumes.
- ❌ Changing a column type or dropping a column in the same migration that also changes
  application code that depends on it, with no rollback path.
- ❌ Hardcoding environment-specific connection details anywhere in committed code.
