---
name: oracle-schema-change
description: Use when a change requires adding, altering, or removing an Oracle Database table, column, constraint, or index, and it needs to become a reviewed, versioned migration.
---

# Oracle Schema Change

## When to Use

Any time a task requires a schema change — new table, new/changed/removed column, new
constraint, new index — before any application code is written against it.

## Required Instruction Files

- `standards/oracle-sql.md` (in the wiki)

## Checklist

- [ ] Change is written as a versioned migration script matching the project's existing migration
      tool/naming convention (check the migration folder first — don't invent a new convention).
- [ ] Change is additive/backward-compatible where possible, or the deployment coordination
      requirement is stated explicitly if it isn't.
- [ ] Rollback path is documented (a down-migration, or an explicit note on why one isn't
      feasible).
- [ ] Naming follows `standards/oracle-sql.md` conventions.
- [ ] Tested against realistic data volumes/shapes, not just an empty schema.

## Template

```sql
-- V<next_number>__add_<thing>_to_<table>.sql
-- (adjust filename to the project's actual migration tool convention)

ALTER TABLE SOME_TABLE
    ADD NEW_COLUMN VARCHAR2(100) NULL;

-- Backfill if needed, in a separate, reviewable step:
-- UPDATE SOME_TABLE SET NEW_COLUMN = <default> WHERE NEW_COLUMN IS NULL;

-- A later migration tightens the constraint once backfill is confirmed:
-- ALTER TABLE SOME_TABLE MODIFY NEW_COLUMN NOT NULL;
```

## Workflow

1. Check the project's migration folder for the actual tool (Flyway, Liquibase, or hand-rolled)
   and naming convention — match it exactly.
2. Write the migration as additive/nullable first if existing code must keep working through a
   rolling deploy; plan the tightening migration as a separate, later step.
3. Write or update the rollback script/notes.
4. Test the migration against a copy of realistic data, not just an empty local schema.
5. Hand off to the Kotlin/Java developer agent to update the code that depends on the new shape —
   don't make unrelated application changes yourself as part of a schema-change task.

## Pitfalls

- Don't combine a destructive change (drop column/table) with the application code change that
  stops using it in the same migration, with no rollback path.
- Don't skip testing against realistic data volumes — a migration that works on an empty table
  can lock or time out against a large one.
- Don't apply a change by hand against any shared environment "just this once."

## Resources

- `standards/oracle-sql.md` in the wiki for naming and query conventions.
