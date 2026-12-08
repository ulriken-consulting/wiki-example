# templates/AGENTS.md — starter for a PRODUCT repo (copy this, don't edit it in place)

> Copy this file to the root of your product repo (frontend, backend, or db-scripts repo) and
> rename it to `AGENTS.md`. Fill in the placeholders. Keep it short — this is a starting point at
> "stage 3" of growth (see below), trim back to stage 1 if that's all you need right now.

<!--
Growth pattern (don't skip ahead just because this template has all three):
  Stage 1: build/test commands only.
  Stage 2: + code and architecture rules (this file, below).
  Stage 3: + explicit boundaries and a "done" definition (this file, below).
Start smaller if your team is new to this; add stages as you find Codex making the same
mistake twice.
-->

## Build & Test

<!-- Replace with your actual commands. Keep these accurate — a wrong command here wastes an
     agent's first few actions every single session. -->

- Install dependencies: `<TODO: e.g. npm ci | ./gradlew build | mvn install>`
- Build: `<TODO>`
- Run tests: `<TODO: e.g. npm test | ./gradlew test | mvn test>`
- Run a single test: `<TODO>`
- Lint/format check: `<TODO>`
- Run locally: `<TODO>`

## Code & Architecture Rules

<!-- Keep this to the handful of rules that matter for THIS repo specifically. Generic
     language-wide conventions belong in the wiki's standards/ folder (list the ones that apply
     below, using the path to your local wiki clone), not duplicated here. -->

- Standards that apply: `<TODO: e.g. ../wiki-example/standards/kotlin.md and
  ../wiki-example/standards/oracle-sql.md>`. Read them before editing matching files.

- Prefer the simplest solution that solves the stated problem. Don't add abstraction for
  hypothetical future requirements.
- Don't add a new dependency without asking first — check if the project already has a library
  for the same purpose.
- Follow the existing layering: `<TODO: e.g. controller → service → repository>`. Business logic
  belongs in `<TODO: e.g. the service layer>`, not in `<TODO: e.g. controllers>`.
- `<TODO: any other repo-specific pattern — e.g. "all new API endpoints must have an OpenAPI
  annotation", "all new DB access goes through the existing DAO layer">`

## Boundaries

<!-- Things the agent should never touch without being asked explicitly, even if a task seems
     to imply it. -->

- Do not modify files under `<TODO: e.g. db/migration/>` as a side effect of an unrelated task —
  schema changes are their own reviewed step.
- Do not read, write, or commit `.env`, `*.pem`, or any file containing credentials.
- Do not make outbound network calls other than what the project's existing code already makes
  (e.g. no calling a new third-party API without being asked).
- Do not change CI/pipeline configuration as a side effect of an application code change.
- `<TODO: any other repo-specific boundary>`

## Delegation

- In the primary session, when delegation is allowed, start `tech-lead` for changes spanning
  components or when a development/review loop is requested. Send the goal, repo scope,
  constraints, and acceptance criteria, then wait for its result. Handle small,
  single-component tasks directly unless a loop was requested.
- If `tech-lead` cannot spawn specialists but the primary session can, use the workflow in the
  configured `tech-lead` role file with direct delegation. If required delegation is unavailable,
  report it as a blocker; do not substitute self-review for independent review.
  Setup and example: `docs/agent-orchestration.md` in the wiki.

## Definition of Done

- [ ] The stated task is complete — not partially, not "mostly."
- [ ] Build passes: `<TODO: build command>`
- [ ] Tests pass: `<TODO: test command>`, and a new/updated test exists for the changed behavior.
- [ ] Lint/format has no new violations.
- [ ] You've read your own diff once, as a reviewer would.
- [ ] You report back what you ran and its result — not just "done."
