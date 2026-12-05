# General Interaction Guidelines

_Applies to: everything._ These apply to every interaction in a repo that links this wiki,
regardless of language or file type. Stack-specific rules live in the other files in `standards/`.

## Communication Style

- Lead with the answer or the change, not a restatement of the question.
- Keep responses proportional to the task. A one-line fix gets a one-line explanation.
- When something is uncertain (API behavior, a library version, a tool's current capabilities),
  say so explicitly rather than presenting a guess as fact. Prefer "verify against current docs"
  over confidently-stated stale knowledge — AI tooling and library APIs change fast.
- For reviews, lead with the most important finding, not a walkthrough of every file read.

## Working Habits

- Plan before large or multi-file changes. A short bullet list is enough for most tasks.
- Make the smallest change that correctly solves the problem. Don't refactor unrelated code
  "while you're in there" without calling it out separately.
- Read the diff before calling work done. Agents should always re-read what they changed.
- Prefer existing project conventions (linters, formatters, test runners) over introducing new
  tools. Check `AGENTS.md` and the relevant file in `standards/` before guessing a convention.
- Never commit secrets, connection strings, tokens, or credentials — not even as placeholders
  that look plausible. Use `<PLACEHOLDER>`-style tokens and environment variables.

## Definition of Done (default, override per repo in that repo's `AGENTS.md`)

- [ ] Code builds/compiles.
- [ ] Existing automated tests pass; new tests added for new behavior.
- [ ] Linter/formatter has no new violations.
- [ ] No secrets or internal-only URLs introduced.
- [ ] Changes are explained in the commit message / PR description well enough for a reviewer who
      wasn't in the conversation to understand *why*, not just *what*.
